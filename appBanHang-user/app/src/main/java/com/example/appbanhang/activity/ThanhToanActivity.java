package com.example.appbanhang.activity;

import android.content.Intent;
import android.os.Bundle;
import android.os.StrictMode;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.AppCompatButton;
import androidx.appcompat.widget.Toolbar;

import com.example.appbanhang.R;
import com.example.appbanhang.model.GioHang;
import com.example.appbanhang.model.Message;
import com.example.appbanhang.model.MessageData;
import com.example.appbanhang.model.Notification;
import com.example.appbanhang.retrofit.ApiBanHang;
import com.example.appbanhang.retrofit.ApiPushNofication;
import com.example.appbanhang.retrofit.AuthorizationInterceptor;
import com.example.appbanhang.retrofit.RetrofitClient;
import com.example.appbanhang.retrofit.RetrofitClientNoti;
import com.example.appbanhang.utils.Utils;
import com.google.gson.Gson;

import java.text.DecimalFormat;

import io.paperdb.Paper;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.disposables.CompositeDisposable;
import io.reactivex.rxjava3.schedulers.Schedulers;
import okhttp3.OkHttpClient;

/* ===== COMMENT ZALOPAY ===== */
// import vn.zalopay.sdk.Environment;
// import vn.zalopay.sdk.ZaloPayError;
// import vn.zalopay.sdk.ZaloPaySDK;
// import vn.zalopay.sdk.listeners.PayOrderListener;

public class ThanhToanActivity extends AppCompatActivity {

    Toolbar toolbar;
    TextView txttongtien, txtsodt, txtemail;
    EditText edtdiachi;
    AppCompatButton btndathang, btnzalo;

    CompositeDisposable compositeDisposable = new CompositeDisposable();
    ApiBanHang apiBanHang;

    long tongtien;
    int totalItem;
    OkHttpClient client;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_thanh_toan);

        // Cho phép network trên main thread (demo)
        StrictMode.ThreadPolicy policy =
                new StrictMode.ThreadPolicy.Builder().permitAll().build();
        StrictMode.setThreadPolicy(policy);

        /* ===== COMMENT ZALOPAY INIT ===== */
        // ZaloPaySDK.init(2554, Environment.SANDBOX);

        initView();
        countItem();
        initControl();
    }

    private void initView() {
        apiBanHang = RetrofitClient.getInstance(Utils.BASE_URL).create(ApiBanHang.class);
        toolbar = findViewById(R.id.toolbar);
        txttongtien = findViewById(R.id.txttongtien);
        txtsodt = findViewById(R.id.txtsodienthoai);
        txtemail = findViewById(R.id.txtemail);
        edtdiachi = findViewById(R.id.edtdiachi);
        btndathang = findViewById(R.id.btndathang);
        btnzalo = findViewById(R.id.btnzalopay);

        // ẨN NÚT ZALO TẠM THỜI
        btnzalo.setVisibility(View.GONE);
    }

    private void countItem() {
        totalItem = 0;
        for (int i = 0; i < Utils.mangmuahang.size(); i++) {
            totalItem += Utils.mangmuahang.get(i).getSoluong();
        }
    }

    private void initControl() {
        setSupportActionBar(toolbar);
        getSupportActionBar().setDisplayHomeAsUpEnabled(true);
        toolbar.setNavigationOnClickListener(v -> finish());

        DecimalFormat decimalFormat = new DecimalFormat("###,###,###");
        tongtien = getIntent().getLongExtra("tongtien", 0);
        txttongtien.setText(decimalFormat.format(tongtien));
        txtemail.setText(Utils.user_current.getEmail());
        txtsodt.setText(Utils.user_current.getMobile());

        // ĐẶT HÀNG THƯỜNG (KHÔNG THANH TOÁN)
        btndathang.setOnClickListener(view -> {
            String diachi = edtdiachi.getText().toString().trim();
            if (TextUtils.isEmpty(diachi)) {
                Toast.makeText(this, "Bạn chưa nhập địa chỉ", Toast.LENGTH_SHORT).show();
                return;
            }

            compositeDisposable.add(
                    apiBanHang.createOrder(
                                    Utils.user_current.getEmail(),
                                    Utils.user_current.getMobile(),
                                    String.valueOf(tongtien),
                                    Utils.user_current.getId(),
                                    diachi,
                                    totalItem,
                                    new Gson().toJson(Utils.mangmuahang)
                            )
                            .subscribeOn(Schedulers.io())
                            .observeOn(AndroidSchedulers.mainThread())
                            .subscribe(
                                    message -> {
                                        pushNotiToUser();
                                        Toast.makeText(this,
                                                "Đặt hàng thành công", Toast.LENGTH_SHORT).show();
                                        Utils.mangmuahang.clear();
                                        startActivity(
                                                new Intent(this, MainActivity.class));
                                        finish();
                                    },
                                    throwable ->
                                            Toast.makeText(this,
                                                    throwable.getMessage(),
                                                    Toast.LENGTH_SHORT).show()
                            )
            );
        });

        /* ===== COMMENT TOÀN BỘ THANH TOÁN ZALO ===== */
        /*
        btnzalo.setOnClickListener(view -> {
            ...
        });
        */
    }

    /* ===== COMMENT HÀM ZALO ===== */
    /*
    private void requestZalo() {
        ...
    }
    */

    private void pushNotiToUser() {
        if (Utils.tokenSend != null) {
            client = new OkHttpClient.Builder()
                    .addInterceptor(new AuthorizationInterceptor(Utils.tokenSend))
                    .build();
        }

        compositeDisposable.add(
                apiBanHang.gettoken(1)
                        .subscribeOn(Schedulers.io())
                        .observeOn(AndroidSchedulers.mainThread())
                        .subscribe(
                                userModel -> {
                                    if (userModel.isSuccess()) {
                                        for (int i = 0;
                                             i < userModel.getResult().size(); i++) {
                                            Notification noti = new Notification(
                                                    "Thông báo",
                                                    "Bạn có đơn hàng mới"
                                            );
                                            Message message = new Message(
                                                    userModel.getResult()
                                                            .get(i).getToken(),
                                                    noti
                                            );
                                            MessageData data =
                                                    new MessageData(message);

                                            ApiPushNofication api =
                                                    RetrofitClientNoti
                                                            .getInstance(client)
                                                            .create(ApiPushNofication.class);

                                            api.sendNotification(data).subscribe();
                                        }
                                    }
                                },
                                throwable ->
                                        Log.d("NOTI", throwable.getMessage())
                        )
        );
    }

    /* ===== COMMENT onNewIntent (ZALO) ===== */
    /*
    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        ZaloPaySDK.getInstance().onResult(intent);
    }
    */

    @Override
    protected void onDestroy() {
        compositeDisposable.clear();
        super.onDestroy();
    }
}
