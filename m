Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838883;
	b=I8vf+Uc5yiMwfd44IZMb6Z2S0JhwamB7LRqNhcNpY1cbQci4joJ30X87GBm+k+pLif7V
	 C9/OuYtPTojbYIpjcBItjXMqBwqW/CBA+U2Q1hXsnhWad2E/6ARbQIRRd0K9XLuv3dPus
	 D+woIYringn2vMlrHr6KumgaOPdunQdyE4lnSvN5ARlRWswibGNaqDr5hDeXHC3qyZdHU
	 nco9emfRK/kUjlnEBvXFt2C0WQiHj8Is7MAtHZDUt8iWB0gQqaeszR3lNDZaxpSi1oFkx
	 j7bVWNJHwPIo6e16O+yzPVl3SdovU8KCaFKEd9k6k8bx2/4LepUbq55H3ApP3399snA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GwFCB300W2ShpQxeDpfmjKKDNjN0WJr2FDQtaDJbLrY=;
	b=KXA5wIur3+VJ0ml22tHpBaCWct2kT5/L3OAwSAcNcX5MIlIxmtFkB/SSvKLWxRdv9FCl
	 +4ICJ1P4w6PekNq8ZHpkaDJyqSdg7fyZ9NizC40MJ5S1Bb4q4Enpm+ZTE+tyHRnMBbuOg
	 Pvatkr9HsuVl1TBaogOZVBHGmSDCgZ5cMyHpFBCi5JnC9Bcho/YfDnqQdHKCBILYcZaRC
	 OyEsL/nvNmoBsMFq8Am0ICuzI9Uyan9lWczxY+cFG3e8NxNYbplLNy4gODlfyX1bE72A2
	 mCjzPeiI1KIXZ4J8pH2yrO7fV3LhE5MMfcG6cFrHXgxWES0oyS79vA2J6iRng89W6qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTGRymn3;
	arc=none smtp.remote-ip=74.125.228.139
Received: from mail-ej2-f11.google.com (mail-ej2-f11.google.com [74.125.228.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA74606A329
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 17:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA74606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTGRymn3
Received: by mail-ej2-f11.google.com with SMTP id a640c23a62f3a-c556503e58fso37815266b.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 09:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838881; x=1797443681; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GwFCB300W2ShpQxeDpfmjKKDNjN0WJr2FDQtaDJbLrY=;
        b=PTGRymn3ZPGs9eiwQhD0zDFReUrqXLcxL+VSnG236m//KP3wS1x88eZCG4CMgGgNOW
         qYCkUjmlIn4nbdQyXV41MCjwoz3Hm0ET4fVuBm08QOJEVzZQp9FMglAiAVs8rfS5RF6O
         9gyedRN9rD6xvHuLlEZQ/1Jij9zTumbL40rRfk/8wrPFgXgrdTvCAB9Elm0wXnVpejhV
         ZEG3IWVoi2qcS8bJnzkTa/GtFob4KaN3lO/f6OCaj4ctzPv6vN/jAEtWAKfN9e/qdzFL
         Ppc+mDB4nTXenFnhs2lB3eN+8aIjrR8f7VqLFwk43GoaM3UyGed9dyNnD98EdohvOoSs
         D6fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838881; x=1797443681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwFCB300W2ShpQxeDpfmjKKDNjN0WJr2FDQtaDJbLrY=;
        b=VXHrwigWHbySwtmx+EaAlfSwuI1oPEqjzP8Ec6qGGu7lXFemHE0sDGa78VbRP/e+Mu
         AVc5uYfZTqOFTdknpioLt2uXji+J2MySnIz4O1uHuZTylwrx1xLPGVUPr6HC9e/qTYNr
         Dn3FFsrzeAMhBfEMXbD6s2RoaxQU2MKHv39ufPDMVdPTCVMPBq8dM6ABaAxI1Qa65mEo
         VtsbTOvgg0m8XLAwZi0PQbHTNvg6Vk/gDqa0gQ98J4uhwq+usJhfTHl2ITp7tgf57Hke
         xGCaGewRPeoEhyXa36k1eXcxCQid067kNyEOg4SG094PY5wsZogmynEOHJ77CoWhclMN
         sxLA==
X-Forwarded-Encrypted: i=1; AL+hErEwjJSYR+KvTO/yatz3iMZpbnPdpk/3BVnzMDNtXi5ZN/cbHhgP3XNLtyGjn4+UxH4xlySDaHcDSWqXkLorBu0=@lists.linux.dev
X-Gm-Message-State: AB4q+uH3nsHVbQPiv5sMpOGBZFZxHiKbmi/Ua0yTUMJBUdPRkdNg+dFA
	Vtg8V0fNCL1g/xSxNhGWq+OigYoeJx1wUpU/N7wT0w8gYIJx3NQ8mbop
X-Gm-Gg: AZFdTZfUiiSpnXGPIDictbTZV05sUivWoxlyYnkSUv7QLJMMBDFBD321fAwgYYPYW/O
	J7nv/RKrVy7m8aZ+L13l9QLRKLodQtzhaJt8FYnVnqDpLNWfYcgpkws8aJ18i1p3zoVbpGloP9d
	7U2cOhdxhrh9HjUApUulpyPLd4kJPEm1aEFKVPLFUGQOjNiCbet9RImXrkyYCXUPzz1uLQIS99p
	AQpOvacVPgRGlLSaaOnnB+D+I2inU2B/CAiYbmIEP29EBHOnoaSGYu4yUvb6CJ4N8SJLkFaGhW1
	if5r4jdHhXU3xZi5xRZQeA2zO32RyT8APDRd/Sms8TaavLYacBMVArWzTN5OM3f/YXW6aQIpMKI
	Do9mDrCJ+qcmov6Lnc18wlGDrklhhaSXZwR4cd3dD+OBq8Seeww5zpT9ZidnkCf9YLh3070UfoA
	Pq5MdTaYqbM2x+7y+0slvGuYoBBBK8TOsUS3e2Wc3Nuv8WiAFvU+2u+39ey6TyN/0GACVtoN3CZ
	w5iz4l5R/LbLDjEP0Soak7VR7pHri+KVdhUmCt7B2M9wpbMFDCSDMXJPG34TXscushaq7XmlIs1
	ZuZSv/RHm8FAzg71SpgMwR0YJFBY6pHB/ykNy5+/NNIMttpCC4gQhfuYCu5zBiJQTQ60IrrUbn1
	d5RpgCL7BIXpICf3lTc8Nc+sSv+E=
X-Received: by 2002:a17:907:84e:b0:c55:9f2c:c351 with SMTP id a640c23a62f3a-c559f2cc628mr161081166b.34.1796838880991;
        Wed, 09 Dec 2026 09:54:40 -0800 (PST)
Received: from zhongyuan-p1.home (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net. [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597983fedsm100658466b.8.2026.12.09.09.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:54:40 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: Dmitry Baryshkov <lumag@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: read the sink again when its EDID was dropped
Date: Wed,  9 Dec 2026 18:54:29 +0100
Message-ID: <20261209175429.291221-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-257246@kernel.org>
References: <sashiko-outbox-257246@kernel.org>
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

On Tue, Dec 08, 2026 at 06:18:57PM +0000, sashiko-bot@kernel.org wrote:
> - [High] drm/msm/dp: unlocked edid_blob_ptr access in
>   msm_dp_hpd_plug_handle()
> - [High] drm/msm/dp: re-running msm_dp_display_process_hpd_high()
>   disrupts active links
> - [Medium] drm/msm/dp: forced-on connectors bypass
>   msm_dp_hpd_plug_handle() and lose EDID
> - [Low] drm/msm/dp: duplicated HPD-high setup in
>   msm_dp_hpd_plug_handle()

These are right; please don't apply this version. Re-running the plug
path was the wrong place for the fix.

Shawn has since posted a fix for another case of the same commit [1]:
.detect() sets dp->plugged first, so the sink is never read at all. His
fix runs msm_dp_display_process_hpd_high() on every plug event again,
which would also cover the forced-off case here, but the bot raised the
same two points against it.

Before I send v2, which direction would you prefer?

1. If Shawn's approach is the way forward, I'll drop this patch.

2. Keep reading the EDID at plug time, keep a copy, and give it back to
   the connector in .get_modes() when the probe helper has cleared it.
   That runs under mode_config.mutex, needs no AUX traffic, and also
   covers "on" and "on-digital". nouveau handles the same case this
   way. I have it tested on SM8550: after forcing the connector off and
   then setting detect, on or on-digital, the full mode list comes back
   instead of 640x480 only.

3. Provide the EDID through .edid_read (DRM_BRIDGE_OP_EDID), so that it
   is read on every probe.

[1] https://lore.kernel.org/all/20261209131935.604069-1-shengchao.guo@oss.qualcomm.com/

Thanks,
Zhongyuan
