package com.example.appbanhang_manager.adapter;

import android.content.Context;
import android.content.Intent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;

import androidx.annotation.NonNull;
import androidx.recyclerview.widget.RecyclerView;

import com.example.appbanhang_manager.Interface.ItemClickListener;
import com.example.appbanhang_manager.R;
import com.example.appbanhang_manager.activity.ChatActivity;
import com.example.appbanhang_manager.model.User;
import com.google.firebase.firestore.DocumentSnapshot;
import com.google.firebase.firestore.FirebaseFirestore;
import com.google.firebase.firestore.Query;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

public class UserAdapter extends RecyclerView.Adapter<UserAdapter.MyViewHolder> {
    Context context;
    List<User> userList;

    public UserAdapter(List<User> userList, Context context) {
        this.userList = userList;
        this.context = context;
        // Gọi getLastMessage cho mỗi user
        for (User user : userList) {
            getLastMessage(user);
        }
    }

    private void getLastMessage(User user) {
        FirebaseFirestore.getInstance().collection("chat")
                .whereEqualTo("idsend", user.getId())
                .orderBy("datetime", Query.Direction.DESCENDING)
                .limit(1)
                .get()
                .addOnSuccessListener(queryDocumentSnapshots -> {
                    if (!queryDocumentSnapshots.isEmpty()) {
                        DocumentSnapshot lastMsg = queryDocumentSnapshots.getDocuments().get(0);
                        user.setLastMessage(lastMsg.getString("message"));
                        user.setTime(formatDate(lastMsg.getTimestamp("datetime")));
                        notifyDataSetChanged();
                    }
                });
    }

    private String formatDate(com.google.firebase.Timestamp timestamp) {
        if (timestamp == null) return "";
        Date date = timestamp.toDate();
        SimpleDateFormat sdf = new SimpleDateFormat("HH:mm");
        return sdf.format(date);
    }

    @NonNull
    @Override
    public MyViewHolder onCreateViewHolder(@NonNull ViewGroup parent, int viewType) {
        View view = LayoutInflater.from(context).inflate(R.layout.item_user, parent, false);
        return new MyViewHolder(view);
    }

    @Override
    public void onBindViewHolder(@NonNull MyViewHolder holder, int position) {
        User user = userList.get(position);
        holder.txtid.setText("ID: " + user.getId());
        holder.txtuser.setText(user.getUsername());

        // Thêm hiển thị tin nhắn cuối và thời gian
        holder.txtmessreced.setText(user.getLastMessage());
        holder.txttimereceid.setText(user.getTime());

        holder.setItemClickListener(new ItemClickListener() {
            @Override
            public void onClick(View view, int pos, boolean isLongClick) {
                if (!isLongClick) {
                    Intent intent = new Intent(context, ChatActivity.class);
                    intent.putExtra("id", user.getId());
                    intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    context.startActivity(intent);
                }
            }
        });
    }

    @Override
    public int getItemCount() {
        return userList.size();
    }

    public class MyViewHolder extends RecyclerView.ViewHolder implements View.OnClickListener {
        TextView txtid, txtuser, txtmessreced, txttimereceid;
        ItemClickListener itemClickListener;

        public MyViewHolder(@NonNull View itemView) {
            super(itemView);
            txtid = itemView.findViewById(R.id.iduser);
            txtuser = itemView.findViewById(R.id.username);
            txtmessreced = itemView.findViewById(R.id.txtmessreced);
            txttimereceid = itemView.findViewById(R.id.txttimereceid);
            itemView.setOnClickListener(this);
        }

        public void setItemClickListener(ItemClickListener itemClickListener) {
            this.itemClickListener = itemClickListener;
        }

        @Override
        public void onClick(View view) {
            itemClickListener.onClick(view, getAdapterPosition(), false);
        }
    }
}
