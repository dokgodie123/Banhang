package com.example.appbanhang_manager.activity;

import android.graphics.Color;
import android.os.Bundle;
import android.util.Log;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

import androidx.activity.EdgeToEdge;
import androidx.annotation.NonNull;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.core.graphics.Insets;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;

import com.example.appbanhang_manager.R;
import com.example.appbanhang_manager.retrofit.ApiBanHang;
import com.example.appbanhang_manager.retrofit.RetrofitClient;
import com.example.appbanhang_manager.utils.Utils;
import com.github.mikephil.charting.charts.BarChart;
import com.github.mikephil.charting.charts.PieChart;
import com.github.mikephil.charting.components.Legend;
import com.github.mikephil.charting.components.XAxis;
import com.github.mikephil.charting.components.YAxis;
import com.github.mikephil.charting.data.BarData;
import com.github.mikephil.charting.data.BarDataSet;
import com.github.mikephil.charting.data.BarEntry;
import com.github.mikephil.charting.data.PieData;
import com.github.mikephil.charting.data.PieDataSet;
import com.github.mikephil.charting.data.PieEntry;
import com.github.mikephil.charting.formatter.PercentFormatter;
import com.github.mikephil.charting.formatter.ValueFormatter;
import com.github.mikephil.charting.utils.ColorTemplate;

import java.util.ArrayList;
import java.util.List;

import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.disposables.CompositeDisposable;
import io.reactivex.rxjava3.schedulers.Schedulers;

public class ThongKeActivity extends AppCompatActivity {
    Toolbar toolbar;
    PieChart pieChart;
    BarChart barChart;
    CompositeDisposable compositeDisposable = new CompositeDisposable();
    ApiBanHang apiBanHang;
    LinearLayout pieChartLayout;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_thong_ke);
        apiBanHang = RetrofitClient.getInstance(Utils.BASE_URL).create(ApiBanHang.class);
        initView();
        ActionToolBar();
        getdataChart();
        settingBarChart();
    }

    private void settingBarChart() {
        barChart.getDescription().setEnabled(false);
        barChart.setDrawValueAboveBar(true);  // Thêm dòng này

        XAxis xAxis = barChart.getXAxis();
        xAxis.setAxisMinimum(1);
        xAxis.setAxisMaximum(12);
        xAxis.setGranularity(1f);  // Thêm dòng này để hiển thị đủ các tháng
        xAxis.setPosition(XAxis.XAxisPosition.BOTTOM);  // Đặt vị trí của trục X

        YAxis yAxisright = barChart.getAxisRight();
        yAxisright.setAxisMinimum(0);
        YAxis yAxisleft = barChart.getAxisLeft();
        yAxisleft.setAxisMinimum(0);

        // Thêm khoảng trống cho giá trị trên cột
        barChart.setExtraTopOffset(20f);

        // Tùy chọn: Thêm animation khi hiển thị
        barChart.animateY(1500);
    }

    @Override
    public boolean onCreateOptionsMenu(Menu menu) {
        MenuInflater inflater = getMenuInflater();
        inflater.inflate(R.menu.menu_thongke, menu);
        return true;
    }

    @Override
    public boolean onOptionsItemSelected(@NonNull MenuItem item) {
        int id = item.getItemId();
        if (id == R.id.tkthang) {
            getTkThang();
            // Hiển thị biểu đồ cột, ẩn biểu đồ tròn + legend
            barChart.setVisibility(View.VISIBLE);
            pieChartLayout.setVisibility(View.GONE);
            return true;
        }
        return super.onOptionsItemSelected(item);
    }

    private void getTkThang() {
        barChart.setVisibility(View.VISIBLE);
        pieChart.setVisibility(View.GONE);
        compositeDisposable.add(apiBanHang.getthongkeThang()
                .subscribeOn(Schedulers.io())
                .observeOn(AndroidSchedulers.mainThread())
                .subscribe(
                        thongKeModel -> {
                            if (thongKeModel.isSuccess()){
                                List<BarEntry> listdata = new ArrayList<>();
                                for (int i = 0; i < thongKeModel.getResult().size(); i++) {
                                    String tongtien = thongKeModel.getResult().get(i).getTongtienthang();
                                    String thang = thongKeModel.getResult().get(i).getThang();
                                    listdata.add(new BarEntry(Integer.parseInt(thang), Float.parseFloat(tongtien)));
                                }
                                BarDataSet barDataSet = new BarDataSet(listdata, "Thống kê doanh thu theo tháng");
                                barDataSet.setColors(ColorTemplate.MATERIAL_COLORS);
                                barDataSet.setValueTextSize(12f);
                                barDataSet.setValueTextColor(Color.BLACK);

                                // Format giá trị hiển thị trên đầu cột
                                barDataSet.setValueFormatter(new ValueFormatter() {
                                    @Override
                                    public String getFormattedValue(float value) {
                                        // Format số thành dạng x,xxx,xxx
                                        return String.format("%,.0f", value);
                                    }
                                });

                                BarData data = new BarData(barDataSet);
                                barChart.animateXY(1800, 1800);
                                barChart.setData(data);
                                barChart.invalidate();

                                // Hiển thị giá trị trên đầu cột
                                barChart.setDrawValueAboveBar(true);

                                // Thêm khoảng trống phía trên để hiển thị giá trị
                                barChart.setExtraTopOffset(20f);
                            }
                        },
                        throwable -> {
                            Log.d("'logg", throwable.getMessage());
                        }
                ));
    }

    private void getdataChart() {
        List<PieEntry> listdata = new ArrayList<>();
        compositeDisposable.add(apiBanHang.getthongke()
                .subscribeOn(Schedulers.io())
                .observeOn(AndroidSchedulers.mainThread())
                .subscribe(
                        thongKeModel -> {
                            if (thongKeModel.isSuccess()){
                                for (int i = 0; i < thongKeModel.getResult().size(); i++){
                                    String tensp = thongKeModel.getResult().get(i).getTensp();
                                    int tong = thongKeModel.getResult().get(i).getTong();
                                    listdata.add(new PieEntry(tong, tensp));
                                }
                                PieDataSet pieDataSet = new PieDataSet(listdata, "Thống kê sản phẩm");
                                PieData data = new PieData();
                                data.setDataSet(pieDataSet);
                                data.setValueTextSize(10f);
                                data.setValueFormatter(new PercentFormatter(pieChart));
                                pieDataSet.setColors(ColorTemplate.MATERIAL_COLORS);

                                pieChart.setData(data);
                                pieChart.animateXY(2000, 2000);
                                pieChart.setUsePercentValues(true);
                                pieChart.getDescription().setEnabled(false);
                                pieChart.invalidate();

                                pieDataSet.setColors(ColorTemplate.MATERIAL_COLORS);
                                pieDataSet.setValueLineColor(Color.BLACK);
                                pieDataSet.setYValuePosition(PieDataSet.ValuePosition.OUTSIDE_SLICE);
                                pieDataSet.setValueLinePart1Length(0.4f);
                                pieDataSet.setValueLinePart2Length(0.4f);

                                data.setValueFormatter(new PercentFormatter(pieChart));
                                data.setValueTextSize(10f);
                                data.setValueTextColor(Color.BLACK);

                                pieChart.setData(data);
                                pieChart.setUsePercentValues(true);
                                pieChart.getDescription().setEnabled(false);
                                pieChart.setExtraOffsets(5, 10, 5, 10);
                                pieChart.setDragDecelerationFrictionCoef(0.95f);
                                pieChart.setDrawHoleEnabled(true);
                                pieChart.setHoleColor(Color.WHITE);
                                pieChart.setTransparentCircleColor(Color.WHITE);
                                pieChart.setTransparentCircleAlpha(110);
                                pieChart.setHoleRadius(58f);
                                pieChart.setTransparentCircleRadius(61f);
                                pieChart.setDrawCenterText(true);
                                pieChart.setRotationAngle(0);
                                pieChart.setRotationEnabled(true);
                                pieChart.setHighlightPerTapEnabled(true);
                                pieChart.getLegend().setEnabled(false); // Tắt legend mặc định
                                pieChart.setEntryLabelColor(Color.BLACK);
                                pieChart.setEntryLabelTextSize(8f);
                                pieChart.animateXY(1400, 1400);
                                pieChart.invalidate();

                                // Tạo custom legend
                                createCustomLegend(listdata, pieDataSet.getColors());
                            }
                        },
                        throwable -> {
                            Log.d("logg", throwable.getMessage());
                        }
                ));
    }

    private void createCustomLegend(List<PieEntry> entries, List<Integer> colors) {
        LinearLayout legendContainer = findViewById(R.id.legendContainer);
        legendContainer.removeAllViews();

        // Tính tổng số lượng
        float total = 0;
        for (PieEntry entry : entries) {
            total += entry.getValue();
        }

        for (int i = 0; i < entries.size(); i++) {
            View legendItem = getLayoutInflater().inflate(R.layout.item_legend, null);
            View colorView = legendItem.findViewById(R.id.legendColor);
            TextView nameView = legendItem.findViewById(R.id.legendName);
            TextView valueView = legendItem.findViewById(R.id.legendValue);

            colorView.setBackgroundColor(colors.get(i % colors.size()));
            nameView.setText(entries.get(i).getLabel());

            // Tính phần trăm
            float percentage = (entries.get(i).getValue() / total) * 100;
            valueView.setText(String.format("%.1f%%", percentage));

            legendContainer.addView(legendItem);
        }
    }

    private void initView() {
        toolbar = findViewById(R.id.toolbar);
        barChart = findViewById(R.id.barchart);
        pieChart = findViewById(R.id.piechart);
        pieChartLayout = findViewById(R.id.pieChartLayout);
    }

    private void ActionToolBar() {
        setSupportActionBar(toolbar);
        getSupportActionBar().setDisplayHomeAsUpEnabled(true);
        toolbar.setNavigationOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                finish();
            }
        });
    }

    @Override
    protected void onDestroy() {
        compositeDisposable.clear();
        super.onDestroy();
    }
}