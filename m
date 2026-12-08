Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796699925;
	b=cfiLHu9tOPsQN0ravn2DIX6XZ15FKN8kVJ8ST9Qe3yzOryB8hMg/CC8XRg+TtKD1RnET
	 5wH+0sSBUQ6kGy03PYPv/wLvl2/nw/1O+fwOO24jrFXJBB1sJIDVqMPczAzptfrg4kULO
	 1rL3Ib5icqT4W6h/htchZr+ErF9t61Y1Gb9j8J8ZStDhzA9/8Emr1GHhZpFSD+CD6TrAd
	 J414mYL7fbLsmtxekYOP6dkoeFhBsPbPjV7qRuOcOUf9gJjO4MjF5X/ghNEBSDg/KFkWq
	 vMRdd1HTxp2bsyUUvfVsVJVNWqSxKHcEw0vOkELNniEMPoiJW8D5HV1RE+5OT+LPDBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wJjle+/gTiZvdmUwGfvN7u8leOI9oJkHAHaB5hdDFM8=;
	b=3KLZMcje6R4llahMfB//edV4hW+ZOvanu1SHjZ8Ft63buwIIFNFuallf613inahqgb6D
	 ftKgBB01ePYAzcbNKhJRTLTrZl5eSXfEJeM71948cHiR/Csvwmuy2xJwy6hFAWm5g/VSZ
	 PEalyRyd2MCTQjdttO0oBsFOhSKRqj4gs0pfaExRRuiDXStyk+ORxHv8ztaxevvlZTq2y
	 iWat2GuQkxwc2iDbrzNGfaKqNBLoWUZTf/hMph5kq+utYIKxQJj5WotlQtq+QxW0aflR2
	 3wLEt8boU07Yab44FttUGiAINz5rzuBGDc4HRq8R4HL9QI6DcjIfeZFAEW5MQ90eIXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nYDmN4Gg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E94606A32F
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 03:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E94606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nYDmN4Gg
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4ada9579947so2363313fac.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 19:18:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796699919; cv=none;
        d=google.com; s=arc-20260327;
        b=eY5mD8dpAlfdADc2y16jDyV2jMhxD4wm5QqROv1OeuYW4U10PZrnqUB7YLMg4HOr84
         cE+gI7sHwXg7gaUtsQZPTjyc+vD5zlqgwkDY7CRdYgwwts3VA0rf+QKbdHSCHF4zdj0s
         MrYUARiAHBFs/2v4XO9GAatO5/kfuflAaLJe0wnAg+HrG/niUi2Gvhf1at07P/tEjuYT
         T+NfvK0AodIf7oH57QawkBlNrxPK7WN97U3kcJUqmVmm8SmGKfQJJ0fBXz6u/Yp50IOd
         mvMVVihBmVy2J08UzFN1PcnTwCdQ2B/3DDshoY+SEJtwZfIxMcsuY7CVPCGGl6GSuIZ+
         NeLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wJjle+/gTiZvdmUwGfvN7u8leOI9oJkHAHaB5hdDFM8=;
        fh=Je+XfjZZELYMeUFG782y9M4oZFPTVtwBgMoamcbwTg0=;
        b=sOKzR0mPb3NUglcktiTr4DYRH7XfuyYjk5gNIspBYx6HF8pb9W7yB/8x7jBnkv/4hy
         AthGzXgNwZf5Fgao9pNEje8cQikFA14LsejSSjZAaT7lzDX6mkvoMGz2FBOGkiI8P01a
         7VLr5RwcbWEy1ezADp6JZlWKm3szh2z+7fy5jKAE8j06Uv8RK7Wq52dl+vd/RTCabcPJ
         q6JN2OMbdAYWYMykrlYv2Frp46Ezj0VIi619kf+sRAc7N5Ct0npgL7lHHwzKA5OlNzdX
         0HOI1Q9IH2O1YDPQGC80XrwbcoLB/w2xJSRiV9py6rRJx6ueCMV9PkIB40EUAYGxPNtJ
         6mWA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796699919; x=1797304719; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wJjle+/gTiZvdmUwGfvN7u8leOI9oJkHAHaB5hdDFM8=;
        b=nYDmN4Gg1sv3kjbivuOoM8nACp4TP2X6zzng8umALUKC08gZEA9fcxpnZRnDpfgZGM
         5iKw1ZxYdW9MXsllvYxHmGLKOOskpmzq1nuXNXKb0jsr1B0e8YQKB+mSCqpFtoZ/Cv/d
         BRQQlU2V3oXF1MEbHYuanqob2CuslXKm3hfpR9ah0WgYGKojA1VgoU+Pi6EOZyBgYavb
         zU5o8XGpGCj+ep+a5sfOeOHcRB/QmYgxha+rYAzir3E92tJqvgdPjgx4oyH/Ctw7VgRE
         zysjCHys+5gcDYv1JGCrOqcnHdiPi34oGmR/cSvb9sOBM61N7rnnYdcPkp1mSeNb72kz
         CmZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699919; x=1797304719;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wJjle+/gTiZvdmUwGfvN7u8leOI9oJkHAHaB5hdDFM8=;
        b=rAozr/XyWwveZlVydWT7HpH59A6+5iLc5sRRFS9QmlJTk+7Erb9lOjkNNB0QDKWEQu
         2fzx59/xO7+Rhc9dBcJfcSjIWMxCqYh+2dc6SlxPQF2Q6wjehkJ1GjFkHlGIgQpQaINy
         y0ojFdJJuFMO8WhL2ydRj3ljoIfw+RH3REMbsuVKN0Tc7DhWGCql2FUfesXWgiH2/sFw
         58lC/oxtTrkx2neAMR0uu/tPM9Epx4JaQERyjy3v6zWLoO1JT3YFEhZiU3m2Oe6tSaJi
         y9LmAhZ+uS+OwA8wzYLWKp6eAJWdt5b5XmCFoHebeuQODJEJ6usWwWDkdOTxPb2tm0yK
         GGFA==
X-Gm-Message-State: APuU4Z892QyKFKFeFiCx9V6zzVDATXooayhlKFyzr/vFbxE3NBC/10jY
	5nf9+9hDj2MM2TywQnmVbFp8rvY6JU1vfOIfYTyQuXOVYkuspFhhNXPJNxNB5QC22JT6/H2RJfZ
	HJetVgFq5J+MKrAEwt8wBGG8Gu6/g41WD743aKl0IsV9eWjzRgNbZf1Aq5zg=
X-Gm-Gg: AZFdTZdZhjaFHTBFe3d1BqWxLL6rwtwt6EmmwCe7rjtcKcNL+vZ++3oCAa1bQLQDFlW
	F7rh5tY7nWvJGBcYFXAnEapJrxKG5+OURk5jVEHqochbbTta2XwdJu4hzLHIfXkLD76uzPTAwid
	rn98Tkbdm7H7zfUjWXr6XseJLx87QUzE0Ko+xAxgykuILHoQSTBm/53tgfrIl2tQtY2+5mKhlSs
	rVrMvLbw5Vwnb9agR1MS25+cXugneJJsHdmf1QIJFhTE/w9J858uiNS7K09Z+UsSzliF+LBVg1/
	eE+XsbbBYszm62TA+vy+nTpU+1C4qTcV7wlwij6FFs0/UjyCmzs2ogO7ciqVDEJIB+ydWJvpEU1
	Gyr2YaPwz7yhMULhjQvHJJt09twjveBwWDgC6OMPLPneOlH/9105Yv2ho9hV6l9gvzN/a6RLT4c
	GWhcOOitklEGy3mDiZvTz3nWK0gjs=
X-Received: by 2002:a05:6871:6989:b0:4bd:2ba9:81cb with SMTP id
 586e51a60fabf-4e3d11203c9mr10588878fac.6.1796699918829; Mon, 07 Dec 2026
 19:18:38 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208015538.1050656-1-jmoroni@google.com> <sashiko-outbox-255619@kernel.org>
In-Reply-To: <sashiko-outbox-255619@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 7 Dec 2026 22:18:27 -0500
X-Gm-Features: Aa3M54os1S7BsrRlbWgaRjuVvsL2lUnJbTbpps3PbRhd9k7x___BH1DoGiDCfnI
Message-ID: <CAHYDg1Tet=6Kn1sjyN4a1+kNxHN=WyU9Xt3C5OEMuiCciCtR9Q@mail.gmail.com>
Subject: Re: [PATCH rdma-next 1/2] RDMA/irdma: Do not flush WQEs when a RoCE
 QP is moved to SQD
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Medium]
> Can leaving iwqp->hw_iwarp_state stale at IRDMA_QP_STATE_SQD stall kernel
> RoCE sends after an RTS -> SQD -> RTS transition?
>
> When a RoCE QP moves to IB_QPS_SQD, irdma_process_aeq() handles
> IRDMA_AE_QP_SUSPEND_COMPLETE and unconditionally sets iwqp->hw_iwarp_state
> to info->iwarp_state (IRDMA_QP_STATE_SQD).

I don't think this happens in practice. I just checked with my E830 and the
suspend complete AE does not report SQD as the QP state. Moving a QP
from RTS to SQD gives:

      AEQ: ae_id = 0x900 bool qp=1 qp_id = 5 tcp_state=0 iwarp_state=2 ae_src=5

iwarp_state is 2 (IRDMA_QP_STATE_RTS), so hw_iwarp_state stays at
RTS across the SQD transition and the check in irdma_post_send() still
passes after the QP is moved back to RTS.

Also, before this patch, the SQD transition set flush_issued, which is
never cleared, so a kernel QP that returned to RTS has its subsequent
sends flushed. This patch doesn't make that path worse.

Thanks,
Jake
