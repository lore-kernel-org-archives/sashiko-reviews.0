Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797509082;
	b=mRX5/F9qxCnoLpCuXiFuffWEt2LvfzSfAQ0CBhzm8pw09bH3qqQriTzH+WuKQ0HkeP5F
	 XjLV/d+huIEKhQi507BcpCTi5XzO+tXhHCjTd0YamFzevb7ne5/6qJfPMbW7yA3NVQpSf
	 9cvWWgFPW7Ty0S2oHPgQFFlAsLIzy6x+hfBtFITg47+O27EemVsQXaDNbuBJWHdWpvGzw
	 TtJNyMFhU9UMX3FAsyKF5UoOZ/YoYFefn/wIDl4CMOaWXrTgfp23NOzyihtDkAUQICwln
	 uCvH1lTmmPuy3g0PIkGtyXbCFy5RGgJs/nf5qElJq3x3s9qM5u+mkM6ZmypGikle1Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mJm/30FgncwP9i5J7naTPF+16Ty/hboSyRrRKC63rNw=;
	b=J0eWMKzDBUtcIachPiqaqPof5hjLQF4c6Goq0Wwh+nMOqyLUct5wee1E2qOb3T1SWH2E
	 MFDTOl2ZrDmFUhdBvkOqnCm1KRL00P2rfn7rjNtFlDjLcJBIYCJm5yqMHi9rSTr99IUXf
	 nyXekw37i3YT2e0YCUrZXTZaxu5Gk0VOWSHz+5scWG8V9rdErcwsnG2najZAsuQCW5Ncb
	 uZBPG2n56QrLazJnsKT31PncSp8L6MV1Fw02LzaG+pcPsGh0Q+a2Lbv08Z0yigtRUjcjR
	 O7iYqj7AjDkmCfiKpFw9HWiW9S1ASXvokAx2S2u0kUm/7ixPQgr4YAsiNe8MWBhy2cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eSWc9akr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB86606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 12:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eSWc9akr
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c3c149c535so11052a12.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 04:04:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797509081; cv=none;
        d=google.com; s=arc-20260327;
        b=LJLy2SsxEp5XM76FLt6i3WhprmeRd6zmvHkMxUP2CxXsSavID+Wvtht8VuX7X27/b2
         pU8ITI2ojZPTfrcVrEeEuaCllTWA2wJkA8o2bpxvNJdMjYZbLCRYF6SNVRmWD97DIstZ
         1NVk7zM/vypr5v/z/KrzebMQj+JcyKDE+BwtRHHeOipW8FWgKrgKtygH07iFXJp6AZju
         xO7GKlDTO5+wx65q0m0fBjDMAbDfj542YTiS480Ukbddys85ZVcNlm3Om8bRcndeiAgZ
         eMDvVmYeu2p/tYVmrCDJiFdwTTY2Zr61a3hCAEn2q8ffuKMNkSBLUoxakKy43l+Czzk7
         1SQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mJm/30FgncwP9i5J7naTPF+16Ty/hboSyRrRKC63rNw=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=AGdSSCDUKO8D9QEWHduvXVsdJnob2V8NV3kM9OvuYVGU8p9+oUTajUIx/Wb/SrFe/y
         Q2DIBd/fT9p+rss0cjbZBixtBz/o+rMwZ6AzCv43r7fC3hfEoXwqZIj33Y3SqktN8zp6
         upzaJq+i/aSLbrMkHayKrmrR+Dco/FJg1ajT/tVCMuL9gtP91V+Znzcn5kgMT2tTeL0v
         mBa9M3LpSCnkk9JItXAqnwf6R/akMm3flsNPigpqLni098E6bQttFWYWX+EnBnuXrgz3
         e5PV7/0iAC7z6/5C8KP6uWWxCZEiad3TG9B1O1lWsuPfu8dsi4VLPptXLw1ZBRx5VIJX
         yxJw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797509081; x=1798113881; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJm/30FgncwP9i5J7naTPF+16Ty/hboSyRrRKC63rNw=;
        b=eSWc9akrGaZLJzxs1e1BFU3VkEAmzFQxNmJnZuTicczMPQMa84SNqoLZuxW25ozjlo
         TblYiov725tr2w9Oz4rQ+ds3eVXjxNUXn6j9rGTDAxdvSy6aVraWYrICOj4RpVZUAAl6
         dHk9iYoa6kNUsb23q4nxeqWKx17g2kvXtsAFcLFRtAArwL91jHpZabFFS7d9/tQh2g0m
         lA9yTf5O/7mjGjUyVOzRu3CpjcIfcjROAFkr3ZSnZnzHaLZNpoZSakx3+P6tIMGc7/B+
         hQ4yM6YWGLGes/vYiLx5FS+W1aqbbGKZoZ/YecszBkBRwBAkzRorFCZEGRFNu1ZPUk3r
         u0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509081; x=1798113881;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mJm/30FgncwP9i5J7naTPF+16Ty/hboSyRrRKC63rNw=;
        b=uMto7sks0Czagk4y/2spv0Z86z+DxjjBxMeaA/SUpEGOq1CqT26RmEFsKA7GjcvzH4
         wxelmzmwKFlgjLc6JJBc3DAtL6ACyUzKY86/tcRJh59ttHgCBPpPLcm0t3tpTsklJwgj
         dNY0O6xJ0Rh+bf+qt1mwLiJGQULb5EEN0G8b02EhaNrVr08P1OZcAh+2K9PmFBO4wIaH
         IbfGijpuO7+8yGQazQ6NeLlWoytOmVSo/SQvNBd6iDGJ8tlVixy5K9q+dF+GlNauAVf+
         0w6DrXhQT0NUYVHuxJtuMJnBsb2L2FqtWBPbpp4H6j+SH2ys4kqNzk3h/XmS2cTLlzyV
         PUoA==
X-Gm-Message-State: AB4q+uHlrUGjoqXZMvzACtf1V/n6X+N7RGgD4TZkWmPngSxusy+hAUt1
	C340uEYyOQD71sZFBkB9CWMrPHj6JQSZHcV7z9zbmiqzrSXUanzS4Unm2V9IkBuuQ8AFsel9fzx
	ZyjYpywWLoCxet+JnnqQhhHCyIFR0OKsLCB91+BIAlBaLcbVMo6dz9Hcg
X-Gm-Gg: AZFdTZeVdsKGqzv1tB2Aq7SRgPCVl+3CqK/OOiaVTcITSd2Yi4BuHAVNnfRbdioZEb9
	w6UF6sd8auWNo24dGUcZuSvBBf3wI+ZaibbAd3NYbi5JIerAaF7T0xq821DxORak0YWqclGxlZe
	L0Zcdxggn8u47tdLPhDAC/gZeIfdgKSLkbkA1o/BmnWOw+cua1Q96OjPUx+2kCAP3NXCFt+Pi0R
	eKp9hwZb2WD1vKCno+0V4dpxA1L0fhOnP8bfE1aXg+W63ElAek1wc5H6lYCuUmb+dOM8+knaGRQ
	zhKaqiQ6IhKpp5jbW44mm6wl6wVKcwVIXGvdP1lJrV6sJ443mtA+QbOMqsF39kSGold7kJpp09a
	fZog4dMtzTGGY8CYBw9RupB5KEKGJXv3xRPdtbs22i76ruWcijzM+gu1L
X-Received: by 2002:aa7:ccc2:0:b0:6b5:70a4:c77c with SMTP id
 4fb4d7f45d1cf-6cac52db4f5mr62795a12.11.1797509080075; Thu, 17 Dec 2026
 04:04:40 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com> <ab594db50c69d7c66cda68d35c026b8c289bac6a.1797408126.git.powenkao@google.com>
 <sashiko-outbox-274868@kernel.org>
In-Reply-To: <sashiko-outbox-274868@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Thu, 17 Dec 2026 20:04:27 +0800
X-Gm-Features: Aa3M54oSXlLPMzsXoGkCrUVILyPNph9S5JCFUq6szg7xNJSrE3_L9kydQ1i9B5A
Message-ID: <CA+=0d2bCWVwXNK3=5te-GZKcvWKrOTnm+fyKrhqqwsiJsF2bXQ@mail.gmail.com>
Subject: Re: [PATCH 5/5] scsi: ufs: core: Fix PM recovery after failed runtime resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 2026-12-17 at 17:11 +0800, sashiko-bot@kernel.org wrote:
> - [High] scsi: ufs: __ufshcd_wl_resume() misses UFSHCD_STATE_ERROR in
>   guard and EH

Agreed. UFSHCD_STATE_ERROR is meant to be terminal in ufshcd (just
like runtime_error before eef1d74bf88f), so we shouldn't keep retrying
resume in that state. Will include UFSHCD_STATE_ERROR in the guard in
v2. Dropping the single-shot inline ufshcd_link_recovery() on Hibern8
exit is a separate change planned for a follow-up series.

> - [High] scsi: ufs: W-LUN runtime resume retry underflows request_queue
>   pm_only

Commit 657d7c48b84f is already in v7.4-rc4 (Cc: stable # v7.3+), as
noted below ---; it just isn't in the base tree yet.

> - [Medium] scsi: ufs: host_sem vs device_lock AB-BA deadlock in
>   ufshcd_remove()

Agreed. Will stop taking host_sem in ufshcd_remove() in v2 to avoid
inverting the lock order with device_lock() during system resume.

> - [Low] scsi: ufs: unlocked plain read of ufshcd_state in
>   __ufshcd_wl_resume()

Can switch to READ_ONCE() in v2.

> - [Medium] scsi: ufs: shutting_down race in __ufshcd_wl_resume() causes
>   W-LUN UAF
> - [Medium] scsi: ufs: shutdown and remove do not flush eh_work before
>   W-LUN resume

Not cancelling eh_work before scsi_remove_host() is pre-existing, so I
plan to handle ufshcd_remove() cleanup in a separate patch. Flushing
eh_work before ufshcd_rpm_get_sync() only helps if a just-failed resume
recovers on the very next try, though I can add it if preferred.

> - [Medium] scsi: ufs: disabling W-LUN RPM in EH breaks
>   __ufshcd_suspend_prepare()

Agreed. If reset fails and leaves UFSHCD_STATE_ERROR, we shouldn't
return 0 with EH's resumed resources still active. In v2 I'll have
ufshcd_wl_system_suspend() release host_sem and return -EIO when
pm_runtime_suspended(dev) is true in UFSHCD_STATE_ERROR.

> - [Medium] scsi: ufs: ufshcd_recover_pm_error() bypasses genpd and host
>   runtime_resume

This is pre-existing: it matches what the runtime_error path did before
eef1d74bf88f (since c72e79c0ad2b), so I'm leaving it out of scope here.

I'll hold off on v2 until there's review feedback on the rest of the
series.
