Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367955;
	b=wCCgBaQSUkpz2wKhzdmaVImudE5UOvc4pPXjNjVtZT9/VHHFKyg+yYuweHNi2cicGKNq
	 FdLLYeBCC2RF99JaJI3j5VMnKUU11TxgBsHu8qX/s2Q4vclx+y6hwn31zCVquOVqadXCq
	 JcIkQKq2n8YWqVoHdhH4ySiEK2G+1HoEwabwS80Dbk7vylXmX+QelLTCkyxOw3XtI2w9K
	 jfHHueL3AaDsfrIUOZM75vEBOiiPLUMgFXmaG/+3PN25TcRGaBujjZT1s/DIHXhvydYaQ
	 CG0ZZpkh0w58E/3H1PhzMtjpN/KpGNBTkJ+eoO/pF4/oH8P8FctQlnJJw/Vdqy9lTJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=FFAz+KaaGGtKWuObP+Te9KY3D0j8rJ1QwmkMz9KstzM=;
	b=B6z8ruNm0xpzIn2XJqZ4x5FJbzCOgrmGSWiBmPEeq4xV+feAYSpr5OU6oCyFoWqa0+AX
	 sOqWTjbZUtzelAlW/4HpveMUjBDpZc0PtmdvWJGViVPmsSSYuNTfnaWfwGK0FKID3ARRi
	 Ci/Ss7Btxy5fC5ZLnKFX+QvZcIzzuLwCvV0oUENVCB1uJLORAYWeHwNyidsdRS+DrmVQq
	 VPgzJmjMMvYMcgmigOBbbyZf1mO7JUvsgAJQ5a2P1CcDXxzlWsAZjZUCgi6s8nwu3rMn6
	 0N02JJeQ/oYr9hKYT8OMUuxuBmbDzUaxY4kD7ZbYvGcR8mLba7o9f8fsluSJtC2z3hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UotFw+8a;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF4B606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 10:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UotFw+8a
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2508029f8f.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 02:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367954; x=1798972754; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FFAz+KaaGGtKWuObP+Te9KY3D0j8rJ1QwmkMz9KstzM=;
        b=UotFw+8a30BRfJARJz9nFPAAiGRNUMHa52H4GuG7gVmGeWnxBiPzgOrL3gtE4NqfaM
         k+6kaNy6rZkaTWUrPQx8W9uTHJGfIrCj0QwrG+tZmSDsO1NBtC6B4Izkw9hDLllRz4QP
         f1l01LUU0CsxnU+h4q2mGRu1hPBv0d4ubo+gON30+7IrtgCWSaotuAyLanmqNqIPFsb/
         J6zQXQ4Sxb/R68mdApgw76atD9a05T68l2wKkZjsCI4CKZYXVbAXkdbwOoT6X6j2lntB
         lohgJ39SQaAy8Nml+w6vWeHRp93CtEe83y0dlZ5e4kFxENU7nvAhSsFW1bfuElglk+oY
         dV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367954; x=1798972754;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFAz+KaaGGtKWuObP+Te9KY3D0j8rJ1QwmkMz9KstzM=;
        b=QmVeSKe5xsJUcslyzueCET8M6KXAsfePgEWer3IbOtxvlE3S+31PRrhPOQVBbrDyO5
         dYqZT2iYzS2yTub3N8LjTvNJjqzTw3GlPSDlt0IXPSDBkznEG/n0jLQIeubdHT0ujhdf
         IqqIJaHCSC74HN2sjnFA4wxKsTPNNt+GG6fIY9Butukt6CCe5N/uvk0CSpa8btoG3PY2
         +fU7jHnPRoxk0GSlLhmV+qeLPjhTD3uPh2PCmTLIkanqw1eDLQfM2ajNfotCcuUo9RGJ
         XT8815ITeI1foMlqJEPNbPQFYdOql9I1tjJEXuoknb35DkVVKKVNviRWp5kIQ46FDvIn
         M+BA==
X-Gm-Message-State: AB4q+uHsOILfxalcnI6wYMTj7lmKm09057QvfYt2/mHzRO7zXz8gAnhF
	Obta0qmqrWbE5osqh2QuFo6ErshVQsp3EuRE7W8Z7osi0E5HmSdT4qQKi+QaN4xP
X-Gm-Gg: AZFdTZe/AqUhNF8Y1tTE9k9yPMkVpqFJRJdTfqBg3sFBKSdAP2bZhN4jKU8coetNxqX
	LqzlzN9gBkVidwPlFVN7lKUTFYKuREkgFn0rfD25NgjNEAaMfZPurwaWBBwl/bfTN2BAw7meLei
	/776llmQwpukrRtMlov+lakjJhivBOqLR8AAgxMBXdxHC8KHRWt1jrjMBOc8BJczvoeFEVMFJng
	kNtrZq79ehw9cDENLpbX7l3niBbYBa8wHcSUi985AcETUQejQKOvQyqe5yIjRBF8LZ18Es1i+Ov
	7xgAznZLXq53Cs82clhvq4h5VTW6qwE73bVPlcZRhJuMBLPpZAmstHUPQ6e6x5vv+KuB6F3/rxr
	scU94qpU8ExpFxeUG367Hm/VtgWzREgt8q8McHSopMCE9EVLE9TTHRAJbpYJKOdV0HhVRA8u+GD
	9SBUWh/3BUSezojEpJ8Z8uKK5PqTjcLACBFXU+wDbegj5YitT3md0pWNUydfthZVB5ECKe4N2kN
	qYUe6a+xzM5HjvaiOEqQy2jLScIbbmPlva/jyjCgj4+SR8uqBgoz7VxY1n8A76uvUDxcjoCMr1V
	a8qQ3fd024NiiCt9ub9YdH2gvqSV+ZcyvwEmWnIZl4B+nsHcYiqv66FcRxSwQu0qvMU6+r+3L+X
	j3he5Q3ofytILixD1N2rEj/+JLSTU/BqgxxPR3w==
X-Received: by 2002:a05:6000:420a:b0:4f1:580e:4506 with SMTP id ffacd0b85a97d-4f1580e487fmr9185799f8f.20.1798367953548;
        Sun, 27 Dec 2026 02:39:13 -0800 (PST)
Received: from [192.168.1.11] (a109-51-194-97.cpe.netcabo.pt. [109.51.194.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm30930325f8f.55.2026.12.27.02.39.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:39:13 -0800 (PST)
Message-ID: <d34d0fa81a6214de8351ca947982111280a04d99.camel@gmail.com>
Subject: Re: [PATCH] remoteproc: qcom: Report a running remoteproc to new
 SSR notifiers
From: Vladlen Grachev <webholt@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, Bjorn
 Andersson <andersson@kernel.org>, Mathieu Poirier
 <mathieu.poirier@linaro.org>, Srinivas Kandagatla	 <srini@kernel.org>
Date: Sun, 27 Dec 2026 10:39:12 +0000
In-Reply-To: <sashiko-outbox-289246@kernel.org>
References: <20261226-op3t-ssr-replay-v1-1-7e0496107225@gmail.com>
	 <sashiko-outbox-289246@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

> [Severity: High]
> Can replaying QCOM_SSR_AFTER_POWERUP here cause qcom-ngd-ctrl to
enable the
> SLIMbus controller twice on PDR-enabled platforms?

I don't think so, but please correct me if I'm missing something.

As far as I can see, qcom_slim_ngd_up_worker() waits for ctrl->qmi_up
before it enables anything. This completion is signalled once when the
SLIMbus QMI service shows up, and reset when it goes away. So if the
work runs twice, the first run enables the controller, and the second
one just times out with "QMI wait timeout" and returns.

Also, if I read the code right, the driver can already get both events
today without this patch: when it probes before the ADSP starts, it
gets
QCOM_SSR_AFTER_POWERUP from SSR and SERVREG_SERVICE_STATE_UP from PDR.

I only have an MSM8996 device, which has no PDR for audio, so I could
not check this on SDM845.

> [Severity: Low]
> Does info->running stay true if the remoteproc crashes with
> rproc->recovery_disabled set?

Yes, it does. But in that case the notifiers that are already
registered don't get QCOM_SSR_BEFORE_SHUTDOWN either, so a new notifier
just sees the same state as the others. running is cleared once the
crashed remoteproc is stopped. I'm not sure it's worth handling
separately, but I can look into it if needed.
