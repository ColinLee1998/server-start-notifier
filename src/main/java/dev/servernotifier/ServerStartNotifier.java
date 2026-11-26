package dev.servernotifier;

import net.fabricmc.api.DedicatedServerModInitializer;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public final class ServerStartNotifier implements DedicatedServerModInitializer {
    private static final Logger LOGGER = LoggerFactory.getLogger("server_start_notifier");

    @Override
    public void onInitializeServer() {
        // 等待伺服器與世界載入完成，之後在此接上通知功能。
        ServerLifecycleEvents.SERVER_STARTED.register(server ->
            LOGGER.info("[Server Start Notifier] 伺服器與世界已載入完成。")
        );
    }
}
