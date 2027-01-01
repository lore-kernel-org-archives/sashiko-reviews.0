Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811871;
	b=slYbfG0EnVr0nyFZopeT5MHZgSmnPF0MTF0rZ+LTacXnPJEn3Qh99vLopf5tkkkDAbwH
	 rH5NJrvUUWjmdVAk189h7/uydikjHVo9JZHoRe0+yiiuoZPcn0MmYlhg5SCaFNmK/Yyru
	 WuIpenjQzw8N4K2ff8Wxl+r+kA5zRfcue4pjRGIscVB5jqDvWvs0LIcvCSX/Y76XsMoRR
	 zWFdeZM7BXecH+1pouIb5BR+gNIj+Tuc5fhXZmxguTbnEFCN/6r7ovNkddcaOZyHVS5al
	 77ShtfcX8rgQuUwULAq4YYkUOMtIyKGOdat/u656SqhBts49XzhQxVCYHMhEsucOQaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F1fEfAz2wN5CP+QN3Q6yXphl7DlJaoczqYKn+5nEcA8=;
	b=1M9qrT5ydraOvqq04O2siFotoeeakLVksPRdTgUcSeNxuqjnOD4Dq5x4P35QUp+pfskL
	 FwzxCGttJn78RJJCmWjWETYfmiTXMwS3PhQFFJjuyPOp0pTMvqqiDtXKfZdxPKdoVm02e
	 jvuQtpV7hiBlQ3ucr2A7QaQFcrllXoTFM5/fDHH/Jakq0y6IIudPrdLVeSroUH46wLoTZ
	 PMXY9lOd7X8IcU37B7+TKoosZq8soJNbbQhR1hUa5hF9T+8XeYMiJN9JiXNh7x2wU9ToL
	 tvTUntOo+Hi+OXDbdcaCtWrQKamvwpAqiqFUrV7oiFvmR+qqfBV8nx8d+SPqqIBTeqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSRO0t9I;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA857606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 13:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA857606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSRO0t9I
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so11699888c88.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 01 Jan 2027 05:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811870; x=1799416670; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F1fEfAz2wN5CP+QN3Q6yXphl7DlJaoczqYKn+5nEcA8=;
        b=dSRO0t9IivevcSJBow0hKEnS5ATvStybImH9H/ZIVaDVD5BpSHJeMWs3xjFwa7Xks2
         G4bPVltc5hIvsoNwlbZKYdY0OTHe1knK4QC+pxzvXGXgizdXzqZHpumQc0sgNNpppElY
         gVogE9ediz0d1S1h9Ai9AwG5lCzVEXb9zGxtJwDymg3T9Jn/qZIZg8aPpE93d5BMpx4u
         927hB5drXuLDEYPK5+mzNNQsX7+XEuhPmFvqT3+Exh2Pbkb3I0E8QDbbdm2/hNkz2cxR
         fUTDMM7lw9eYr2kIERjEFHyd5ZJiA09mmmJwWPNqbiR5y7286WpSoXJUijLIAkwmhgST
         NPig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811870; x=1799416670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F1fEfAz2wN5CP+QN3Q6yXphl7DlJaoczqYKn+5nEcA8=;
        b=IclBZcTinOAbln2jBo3ad/UQkAKHx1/P1it6K44HizKg+OdBvkOP6B92uYUZtVEZUU
         csixH3LEqjxcgx1vnCd+JlwiIIGfnFLJ9mm+hobqijNlF1VjYvJ2cDONAxfbASPXYAhv
         qWOgemU+T2tDk+xLq8QLuJl8RRk+EAiQ8SbB7M4Px8HQvFPgMX+4uCaI4r1Yt/mqrEoG
         Ef6ucMBtV0FlDGFr20b63zkIUGee+zMmu9KsrNqJOQfdU0VtvNXMmYdOXEE7TXeO0GbW
         N0W/kWzjjXvxUFU4SyEAhQWAN1uLoeatywOnHp+C+59YSg2ZTKikVhpzByz8Av/TfCFw
         OK8g==
X-Gm-Message-State: AB4q+uE9W0bTMNxK8gVYa9iAQFlF9qi9Aa95lGveQ11p3SMo6g5N2DTQ
	/5ciBgEQoy2GS+PNh0FMAnpEZKwPCCLNfkmj3QJwC5/mea8Z2Mou1fPoYpjF
X-Gm-Gg: AZFdTZfeNMLnzeX1AKnHUmRPZMdaCifpQLqA1MxQQDHIqb4IfrG8Qg96WsnkDCbynFJ
	eOiAYOLcCMfPTcAvxZcBgQT5A1JuFDUkrqsOnvG92VXhILAJ57U3hm3mFp3wGoCbCM+ldZEjbGm
	U/GD/fT5cJaASdmTaNxCAG8UyjFg3wBxOedMYpcZkOPjXtEDG2JYm8Jlc6fHGKtmP/4LP60S3GZ
	3tNdY6vTNnTS6K4x4BozdpYf0GRGGRCvqjYGQP5405T0eyrEAA5kmpR2+JxECbgu3Rf+YGuGnfV
	9Myi2k0AvyQFFyQaYD0/eGnzqSUo35q+/i2K6ePEJM/73LWoAEN3QIsaJIIRSrHpuR+F7lR6XPC
	ZNYjmqOMX6Za4S4vGoVOId3taCopmun2OWHTtuJfdW+m9lOOoTFKFbHtkaPj75PL/dGcv6hMtU2
	zVNpfuMWnjgBiSZP5rf+jjYghQ3zJG8c3lLGTVG6GTQE/MeR61z8G5DLBS5LV+fQyE+UrsgaOK3
	W5x2ui0BXETo+7i6e3FuOUZ7p2sJfEZv3HNA/tX9WWCYG6U/kj3W/D7eABBrv1wSHrnZgia61OL
	VMFxXNBwOs18ENbsj/dFF89ETUlpQek3JlYK4k093gCOTuZKpi4X0rd52/3lfA==
X-Received: by 2002:a05:701a:cb9e:20b0:1b5:4aba:b087 with SMTP id a92af1059eb24-1c9b40ebecbmr32271507c88.3.1798811869693;
        Fri, 01 Jan 2027 05:57:49 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm105372053c88.2.2027.01.01.05.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:57:49 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: robh@kernel.org,
	tomeu@tomeuvizoso.net,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 1/2] accel: ethosu: Fix race between job timeout and completion
Date: Fri,  1 Jan 2027 20:57:43 +0700
Message-ID: <20270101135744.637440-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <sashiko-outbox-294710@kernel.org>
References: <20270101122322.637080-1-congthanh.ml.2509@gmail.com> <20270101122322.637080-2-congthanh.ml.2509@gmail.com> <sashiko-outbox-294710@kernel.org>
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

On Fri, 01 Jan 2027 12:40:39 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can ethosu_job_timedout() still race with drm_sched_run_job_work() here
> and cancel the next job?
[...]
> [Severity: High]
> Can enable_irq() here trigger ethosu_job_irq_handler() while NPU clocks
> are gated off?

Both look valid. I'll fix them in v2.
