Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350659;
	b=wxzzdVQ3YEoPqKUc0h4uKbafVgxOX2LiS1NVkXq1vZ+WiAjqeGmGvpRHHbhsT2xUHf3n
	 KvmoBTcpi70rujzOQEDB70Z/fFywn9aBitBEZErjCkqWKOzysfaILkHBQcqODX66VECez
	 rLF/6QMDGExfmEF20kK/R+YYGuJoFXPYOXhe7mp5eTfuEMK23KQ3mP14t8+xRb7LXYSjS
	 6ZfycQ077qB7oX3OkRep/8Wg5vgu8Zz7fZ7zSUNbkGNhKmHtbVTsbK0wBR2uHbNyN4CIh
	 8hRpRMUJWjqI1AdOcQGVS5tIUvzSfW74Lvevj8kx2nZbop1B0jEan1niugIT36eZxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U42S2kVHV6+oMAUixSdcwVKeyDsNh93WUVIn6AYR1fs=;
	b=RWdQD6cZr4ojQ2mMpdskOvqAAxldlMUz8ItAor1Gj5VWXhe5fNX+bj/kcPXx4UYbMEUL
	 xunrE2NRJQh070JYWTVb/UzsEcAKLSyyhxH6cwUWEpa6z0HUOl8HXGktHWjZiMDxGI7mW
	 hSuLiFiIjIoD7jR1d1UT6LtcBMtpDwCgSzK2IUfpDXhunUG81S3i/ApTFUuBWudVlDW0l
	 LIeQoxIokd0j+MQlgQqnn2mNcR/PmDie/tYXYsJW552Ogbx9nO8zqmpcqde4b9UzXbevg
	 ngMMrgVw/YKv1t27ZVghiEoLEMepvEgl54R8j5wkT/C1YLDQ7nN6o+QsINkL7R/uyCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0moe4gk;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCC4606A324
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 16:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CCC4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0moe4gk
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921d59aa5d2so6267606d6.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 08:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350658; x=1797955458; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U42S2kVHV6+oMAUixSdcwVKeyDsNh93WUVIn6AYR1fs=;
        b=b0moe4gkVgFfA7e5YELHl5pc8al69Ot1gxaioLei8rEhSh4wiTPCZLivB8hBkQsgsa
         42o5lMnmS6huwCHzV57ofyfbR5ES8Hjqg6flU95m3uht4n26Ulo5JJhYb3XfwPFnTTYy
         5LpZ1IucFe1StDXqJj2AiAYdmt+0RaC8wGMaqqSb9ycQvP/t0l1yH5pNpwqBHJk9VvHe
         4rjC3mUT3BMxwNrGlwcvNSb8DfltU/U+MVKTcyOsCJY1Px5R/5ZileIz+DW0COEDDESX
         PQGjGQ1tazO/rXmPUZRi6JVS1pWQg/23UCEIh+DB7y3QH2sF1OSLEYV8GRyX80qXzK39
         b0aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350658; x=1797955458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U42S2kVHV6+oMAUixSdcwVKeyDsNh93WUVIn6AYR1fs=;
        b=WfsYaRZtdWOfdy0xKDw9KHSUJtmw0C+od1qYb1iAj7F9OROnyYzC+81IqpJe7jyuY6
         FLL1dpuJ3JIcj6fJuVlbKp6YWjm29tVk9yAGd2mrpACbNgl6Vcsj0TCgZhaSJ61ENTaE
         xBL09KuoKFh1ANoQnUDvBjMCjLknt7JjkzEfCRL9UnaWji7ZJ1Znb2FjCxBZ2AbzMHQ2
         VBUCApUXuSnCgfe4NhR4c3guJGJp6/4Auk7/kHQPwj6at90MOweUpAnHtI6yFcbK1l5U
         QriP44ojUcu2X/NQJ2NzSowH7BMoocPiSeYU7MdNap2Xqlcbp5njU/DsixDNiePXYNz4
         KdSw==
X-Forwarded-Encrypted: i=1; AL+hErGTHTQEMooQEGYXqVe+IhG6duYTzAt/A+6ZY5epCPTumELvQ2bylLmnbNgADWLVyaO0ppuvQJ6fY1dn8PMoACQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEIORpCZfGyJrdnfbc/Ilw38XUb1Az/NB4sFycb1KZCkXWLTXbr
	yfJCt42SyeZUmpFa7WViw+Zh9oUahUrpcmhTENaDjHUCtSi+u+FhBMCF8NbMmmMFv1I=
X-Gm-Gg: AZFdTZdkW39yWwvi45DhcYyIozP+1AYmoONZc3ZfcsKpTMX502NB/BYQhETjqZlXTyl
	O3ENTiPXcZR8RxHoEENYYHAytKNIOIQmWvXXIMd8OJ5TtbNmczrnsNvoiWMEsMJsSsSpr08fgX6
	iLKaFoe1vpa+v/exV8+OSITPM7I7gBT78sFoMD2XCvdk4a6jmbCMg6bq/4I8Amvy9QCOPBXoxNC
	fKkOE7UQlq55YAY7CN9PDbuUEf/thzqvqY26bDO36RHgxAUrEApIHOxDTtlQWe9zhu3IclKGceU
	y8KFx0nJJpJSPSv9DqudD4AtJ4vfh2Gj/+y0dKDlvpskFDE8deEEjjrQHErBHo09wBJ9plMQZoJ
	JoWIKBFzSDJ2/OUcrUfljys5YYgiNAdDxjKHfmTE5RMQ5/+sG5a2ySiaMjHXpZ2K78RMv7Dp2cA
	26FR+rnGHx016RxYfB8j8ZSAGIXqgSiMpUHnmB5RdJUpUNob8ggQz+0r/Cgd+eKYpECU48Qk+f6
	ZUMLFRFRvXG388gs52PSaLHm292k9JuLrBcOTo/E1MUYlG9GTZ3a1tB4iu2ZvWvYXMx7UKXlvx3
	6mNAY58oPwnjfaNGUDLSk9ONu6whVy0H7xSWCu51X3gP/rOweXbG3qdmWNVQWKBkgVd9X/lOs4l
	OFaMOlJWcidS8kkLoSIBhj1yiowCCxZri2jNDHUyCaY6yGiAmTq8Hyd9sNB1Rmf9IhDujA/3Gd5
	68z1PHMQba
X-Received: by 2002:a05:6214:3d89:b0:921:2f46:6c7b with SMTP id 6a1803df08f44-923fc077628mr182781746d6.26.1797350657843;
        Tue, 15 Dec 2026 08:04:17 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net. [24.101.237.33])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d64fdsm13617466d6.12.2026.12.15.08.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:04:17 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 3/3] drm/i915/hdmi: Allow fastset for GCP changes at 8 bpc
Date: Tue, 15 Dec 2026 11:04:14 -0500
Message-ID: <20261215160414.1777848-2-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152539.1736889-3-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com> <20261215012727.785000-4-alexandre.bury@gmail.com> <sashiko-outbox-269990@kernel.org> <20261215152539.1736889-3-alexandre.bury@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I've now also tested the live GCP change on an older platform: a Jasper
Lake mini PC (display 11) with an HDMI monitor at 1920x1080 and 8 bpc.
Its firmware lights the monitor on pipe B with only the AVI infoframe
enabled. I booted with no fbdev client (drm_client_lib.active=none) and
no compositor, so that the first commit after boot was a property change
on that pipe, without DRM_MODE_ATOMIC_ALLOW_MODESET.

With the series, that commit was a fastset: it enabled GCP and SPD and
rewrote AVI on the running transcoder (infoframes enabled 0x10 to 0x31),
with no state checker mismatch, and the next property commit was a
fastset too. Without the series, the same commit fails, on
infoframes.enable, avi and spd.

That first commit also has to turn HDMI audio off: with audio on, it
raises the minimum CDCLK from 74.25 to 192 MHz, and a CDCLK change needs
a full modeset on that platform, with or without this series.
