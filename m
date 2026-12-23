Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797993012;
	b=s7AvqDrF5agOTPWNpbdJHNBIXNTnUkviYuPPL79uIUhg1eeLhSRG9al+0QeWkBluJOMl
	 bBNzXNVuSR9EGochCqk/R2G8IA884uV3HvFpcByI648GDnqJgSs7Axh7KvJ2QDO6gZR+O
	 6H7X1eEv+4UySRDDx44rlOXvDEVgosGt3XJxKgvsmR36aebgxrH4Ru7RLmb9asYJlov/h
	 tSbsGittpBmzwpyqYQY2Ihknn8yk1zPNRMFWBhF92xtxFtiCoTpP64VgGMwEsq+eXv0kw
	 uNcVWGPCPkMyoWS+BnpwDNwEs9VvTo6bLCH9F5rU+CQagKtFeYK63M2j9OI7sdUoKqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=7JWIYaNN5s4FZPqAA8I4H1/HwoWwmYura3vsXWDOB7w=;
	b=KIYPCs91b4GG+jrNLX6MBrTK5gMvCG41T5aQxXAAmhlZc8I8X8jKPeqWRT7PDYIFG82Y
	 RB1DrAM0oPsoSSD3Zk9uf23WXSRXADVwT6w7S907YONZXN1hfdBR6BLtTAmXzA2/q/lXX
	 SuyVXS/j2mDvAAZxYfbn6h4mbIXYswCULAZ+ORTod6+/bxbou0fdwFhalMi9MMDjzCHna
	 cJSTjhhIDyE4XcAjE72ZLdKSd0Ir/GmQ5fTjEL3ZioXZzsfOcDYWGEngkoznhZrIUdNxQ
	 IC/6N1K2kVVS/mv3I7T+1c/0cd2Zb+7bC1HwaadgwvwhqJYGKhGUJTIRLZwImt3Xcqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=We1Mcx37;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A06606A337
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 02:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A06606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=We1Mcx37
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so19989a12.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 18:30:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797993011; cv=none;
        d=google.com; s=arc-20260327;
        b=VXs1alv7sH8nD0xOTSXe2THwMlvEgYJSv5SskXJiehPNwFHr5BenTf8T9p/Jn/Kfjj
         TlXwGBtiWJSjPETmjbBMm/Z8RxuSDECnPr8AGDsl8s6OYFiw4a+JyDw4JRR2/DIqH7os
         2B9dKXM1jlCxohLj+/TSqa5XFcLCxidG/+7Hc7d0G/SSjE+r8UVP1ES69I7eNUPVvh3W
         R9kY5O05e9dsb/9cQjIIBStZLUsv7KEexh612cPcQXrDW1wiUaWkuf+A2bsqowHv8/fL
         K4Te7WUbNJFCcfvAH5f2L0bjN/TAhafPIt6vs09BVAjVDE/Ez6hLESrFrT99Gc7umEIV
         IvsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7JWIYaNN5s4FZPqAA8I4H1/HwoWwmYura3vsXWDOB7w=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=hpoQEvfyVFoRtLL8D8o+KjqghYYthCsCkKl2VTjvjkpWybrSj8YXIbMzyAeiDLysiD
         kcGAv037aOIlndF9E/do9plWq0e5dJZCSNSAu2eKIowQrLaQVn9yPRtn1ud5De3R84KQ
         JWagyz1QoS1b6E7y/7H/oiVUkRuMLyxLloieSondNYkcsQDjITrAuOV28yK+uGTeqW/u
         RFW4FyPCbiQiyqgRYywlD32eZ3BbtxmBqEbOE3gs/B+1VZCFWweDAYEILWn4+vpSH8qD
         NqwNx3OhMXCvxgWTHe4Sihha0QARc1UrGL1sSs9F74v9B7r6L3DSg2DtiT2vFeKVEZ9e
         moNg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797993011; x=1798597811; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7JWIYaNN5s4FZPqAA8I4H1/HwoWwmYura3vsXWDOB7w=;
        b=We1Mcx37Rrdd9OhxLbr6fNZhNi36SopT+emOphHHevAhmys3dyBVJDhEkpmIhOaak0
         sbbdJQ2MS+5BSCMtfNEuH8EVY30qweA5hFriWmFSBYSFlTmVF3EudCHW+bCkrBk8rXuA
         XPjd6T6o1F2/wx9IOfk/hhoLZ6rTUO+WxnKS4uUPzyQ656INzhzY0nuBakPbLVhzYsln
         UdfGzEcm2qowaAmLh5mVbSxmbG90Q5cosQbwqZhH8zvyku59fYuztqsic6m3TMgLcuYp
         dm/wBPyfysKLKgM04VMNmsLy+2M80L9Hd5UY/IGm1JEkviZfIPKEacXPtsqnZNkioDPN
         2zkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993011; x=1798597811;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7JWIYaNN5s4FZPqAA8I4H1/HwoWwmYura3vsXWDOB7w=;
        b=LvHBgY6bN0zhZXjBTvorWzRQzyaJ4O5+DNf/XsEYOhPChP+Tt2+sMh7RntgpwyQSpR
         pbpfELjZFtIZ2drE3c1LXAeG99RoltoZUPzfimlIGWVVt6nkuJ7u7JAqFEt/X4DXf+3w
         Hzl56F79xDNGk9s4RTfHuQ4z9FFBLf/lLTTr2Fi+OU5a/unC6H/jcGbJWNEuO7J2KCkS
         eunFc5JWz9HSX0VukDdXyU4qGhhjXUkVf3wjrSs63bC4r3EUuPlSSq7SqpbqynsrQb6P
         /xS5U0eLEzmxnwKqChnSBWJBgyB551PSqnXmlzcZ+3EP8OyJfnJh3gcw4XD8RwDVAyjl
         iRIg==
X-Gm-Message-State: AB4q+uGNXD9SCT+TwJk9BHWybA+HpoF3XB5I9BZXGU4XFKmoMbjtJxAt
	XTKrF0VleoTozcsv/KzTawopnLqNhscfdQWKGNePM4kn+BKAcDSCAOBKzOiTubYRam/YkhO+Zak
	6Cos2Wai+LRuGf2UQVXKQy+Eqf5uOGfwJUL18M0brtgAVs1+HAExUnkwUgVQ=
X-Gm-Gg: AZFdTZdgLCETwmUhirTYRVSqTVuWNCE7UjyjeugHh14I2HrUZdx7/K4vX+24b/x/Ltx
	PIcOtDQ0xnm+Z0pAH5ssmviCB1H0Qx1BSILXQ4mmursTofAhmK+gvnHWLCk9JHMyKNUTdpq4D1x
	bVBFfdcPxta6Eoselr/YO2axTZkJNPNzwEMiSdYkd9Uf730bYd1PjjVGKUIN8DsrYVuX/eA7gE7
	Aafc/PqTGdeDgKq30SmFWEbjmlgNd7StOrdmoOQvN0et4zwUTJOh5kANPQYwc9ZyWXduzPqSKj6
	YYCC44oeBTCxMjoFZGtFW5+XCH7Mbp5z44T5iJ/AhnudSECy9igb9GX6QzK3Ag4vB2dIUW5Busp
	g1mQTYbcLElNs/nZQH9M3qjHiBUxI7VSrmSlBRClEPSqEHO3XIo2I4jjAGRs=
X-Received: by 2002:a05:6402:190d:b0:6c1:ea17:60f1 with SMTP id
 4fb4d7f45d1cf-6d2b4b19cc8mr122625a12.17.1797993010539; Tue, 22 Dec 2026
 18:30:10 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-8-powenkao@google.com>
 <sashiko-outbox-284269@kernel.org>
In-Reply-To: <sashiko-outbox-284269@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 10:29:56 +0800
X-Gm-Features: Aa3M54rVVoyjHJtxkRYca_28pb57XHQAHQqxml254UfL_FPB2FcFPR7oiVjJ-ac
Message-ID: <CA+=0d2ZzZT3o7Y0HUH9_rBC=RTQCJcjdCsRD1yLq3n44XX_2jw@mail.gmail.com>
Subject: Re: [PATCH v2 7/9] scsi: ufs: core: Disable W-LUN runtime PM during
 error handling
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:35:37 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can disabling runtime PM on hba->ufs_device_wlun allow consumer SCSI LUNs
> to transition to RPM_ACTIVE while the W-LUN supplier is still
> RPM_SUSPENDED?

Keeping as is. On non-fatal EH, wlun_dev is already RPM_ACTIVE so
rpm_resume() returns 1. During fatal EH, consumer I/O stays blocked by
host state and tagset quiesce until Patch 8 activates wlun_dev before
unquiescing. If recovery fails, the host stays in UFSHCD_STATE_ERROR
and all I/O fails with DID_ERROR.

> [Severity: Medium]
> Does disabling W-LUN runtime PM also cause a racing system suspend to skip
> __ufshcd_wl_suspend()?

Keeping as is. On recovery success, Patch 8 activates wlun_dev before
releasing host_sem so ufshcd_wl_system_suspend() runs normally. The
remaining window only applies when fatal EH fails and leaves the host
dead in UFSHCD_STATE_ERROR.
