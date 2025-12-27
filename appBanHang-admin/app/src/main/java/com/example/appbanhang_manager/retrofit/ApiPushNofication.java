package com.example.appbanhang_manager.retrofit;

import com.example.appbanhang_manager.model.NotiResponse;
import com.example.appbanhang_manager.model.NotiSendData;

import io.reactivex.rxjava3.core.Observable;
import retrofit2.http.Body;
import retrofit2.http.Headers;
import retrofit2.http.POST;

public interface ApiPushNofication {
    @Headers(
            {
                    "Content-Type:application/json",
                    "Authorization: key=ya29.c.c0ASRK0GZijOYUOL6ZWHbL2WAiZjGHfSXukE7mqKY0G7fQ1vd9LO3zaeIbH7B9FVGdXZ0QHObw0iknzfW8gpzu52I3uTiL0fWZBtW8hbVz10bTyCorbFq95GhL0wIq83zzXaHWUgEAy9q5UbFCAyryI5WkerCPVmjAJALX5wIehP3g6pGawB5ajqhs8tun2TokwNKoOyvt-_RUOZBHYyNsFgIioMxur3TTIoJ47gEKywl-xCh4bkl2ENDuspgK4eecbpAVPod7xSeCNiIjdGF4eHW_UZ5vM7JuMEkiWgVn1w3e9hPGK_L-cRWsIhyDDLa5e6rKuIwgt4b_UQEYtohbVEIXcFFcdl2rW9hBATZMg8CRB6SOFcjQTxyLV3pOR6TzeBSQL397AxyvdlhmBImosUlWFRlMVcYa6088jQ8fqWBFt0FtzatIf2kZj91dtgqQgBMjuS00t9hbxfzzSFSBVpcXfnJeJRu_ShcBW8if-Xy_fqR53Or5Ub5OR7scY245yUh3pY14pamYcFO7y0orx61iYrbIQcegBZl-SQfldc1fpvZQ9-JUtgamcOSeaw7bRUkXgzWod5u4bYVmv8WmXtaWm76hxU-3k35b3xo2cu5SUxihqdrVm39uRzbnxy1-Iogvo78IRUBz1wdXVtl56zu9Rk-mzmShdBYu9-Brf3kznS7esO90xQ-lmqMrzJ0BVl1s-eReYIR8yMyu2JZ4cXeaXR_39Q_0ibVmygog1l-Zxe74IB-19j6pSsVIhlM6QsS7xlbvusSvvrlg-5dmlbbF4WnoM8IkB10zwYzcgy428tYZpc9pXyxkzY7Y3IBczed19JU6RWvZYqtfZV-rlOIS1YBMF1R8Woopw_xpuWiyMS_slBvWgtgX6Mlgwgu05FzUfSMogWiySmlq6V83rgtxlcr1Q-RZOB59auIzoxWX875_Y9agIf-hq8gS4aageQXwhV4F3ib-jy2fmjvn0oVigcudSf5Ue955z3jkjexawQe8VonMuyJ"
            }
    )
    @POST("messages:send")
    Observable<NotiResponse> sendNotification(@Body NotiSendData data);
}
