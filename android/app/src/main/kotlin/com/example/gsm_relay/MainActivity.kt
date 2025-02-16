package com.example.gsm_relay

import android.annotation.SuppressLint
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import androidx.annotation.NonNull
import android.net.NetworkRequest
import android.content.Context
import android.net.Network
import android.os.Build
import android.util.Log

//class MainActivity: FlutterFragmentActivity()


class MainActivity: FlutterActivity() {
    private val channel = "ru.myPackageName.mobile/bindNetworkToWifi"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channel).setMethodCallHandler {
                _, _ ->
            bindNetworkToWifi()
        }
    }

    @SuppressLint("NewApi")
    private fun bindNetworkToWifi() {
        val connectivityManager = getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
        val builder = NetworkRequest.Builder()
        builder.addTransportType(NetworkCapabilities.TRANSPORT_WIFI)
        builder.addCapability(NetworkCapabilities.NET_CAPABILITY_NOT_RESTRICTED)
        builder.removeCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
        connectivityManager.requestNetwork(builder.build(), object : ConnectivityManager.NetworkCallback() {
            override fun onAvailable(network: Network) {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                    connectivityManager.bindProcessToNetwork(network)
                    Log.d("Forced wifi usage", "onAvailable: true")
                }
            }
        })
    }
}