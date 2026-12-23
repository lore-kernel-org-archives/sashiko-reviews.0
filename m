Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797989177;
	b=Byg3IWDwQvdo37s8KagGcui/sXkl388fyYi2rQjQ+WL/2vpWxV+QOS4V8mwq2v9opqrR
	 VQSnA2mTOhJ8gFmN+WRJSdZY76F2gCBhIiQUDl3/vzLSk4oSch4Uzxm0CzqwAyL6lEXPx
	 QJe4BK4mbfJDWsssBf3MJbCWcAHzwlQj9Be6p6BIxYgp2I9ATdkfyzrb4HP1J5EKBpuNY
	 jkLxDfy/wCZmyEC/Qb93vWpESi4BdnjawcWNwdm38L4MRsi0QRGlv4IenX5D2+87xu2DC
	 uE5FUCvFrZHNvCd/p6sbbXhXPGW/NdW/ewAZzAo4WMboFMx/tqbHUP65btC3shubMOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hD3iiY58TbDzTzy1WRgEAtbWBlXfSOjpDSJteIY0KLI=;
	b=H/NcqtDPfZMeBbgFKtPXz9qS6nwho3QMGiMJ9MMWx53fiyr5wed6DXYEnQ8CmWQcQkoM
	 9xWoNUn7xELhuVdbTViVLSZdcmSLuKUBgdVH8FENQ7REOIEXUqB3zR4FmDena1dQp96pO
	 kpdC9rjP+D2MxgeeRdUcbhHApiHY4YEN3mq7aI5II7VUjZufDRkhwxiEJ7cG2GyRfc4x8
	 k4XTQ9ctLP5bgOhcpTTNIXoH8+RcEVcuIMWToyy5FYUhnMs+88Sbmu65LYjvoQ/sy3vGj
	 hC8Y8D/CnFHyzZhJzLXItMS9NFPA/Bv16Z5gvmDIPQR/BXuVw91WxBsHlWyf4l3xTjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D0Z41laH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DE8606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 01:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68DE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D0Z41laH
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so19634a12.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 17:26:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797989176; cv=none;
        d=google.com; s=arc-20260327;
        b=AoDODvuTQPkRCwT62lliq6PdpsIx+tchNboxyNCxdcu1bv1LUplhdDiJK/o/yCvfF+
         AlxKF7hKVU14y1xCwegKWQqWobJoH5aJ+213b23WYp9NM60QNbFWJh442cSOfKjPjVUt
         dXzLBwntOM2FH2YEePeaNWdpv9eG/tb4rLD7r4A693rsxdho/LdeOOBDhz26HtnK5tJS
         i7wFHw3VWRQvVCeT7Ie+rvcyibM4rHexpLUEz0TNp2abSAIIeJcYjjsibkhxHhSV9F+S
         qHeM2tHs0adcsm3aYrPmIIXUed7gI0HNScxJ0pqtT7SxmT8An20xfF+ONoBgeHUHDpcx
         dprQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hD3iiY58TbDzTzy1WRgEAtbWBlXfSOjpDSJteIY0KLI=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=r+E7GMldAtaFBztMubNgPDrrbGue395MtWt9Dy754G3263fsmEi0IC+XqOsVv3Zgda
         IrIVk5g2MbzhF9Mib31QaNqqu0I42V0FfyBqAOSYb0O4BXnysABXLtSLPizUu45Stm2b
         LA+T/kbNJw2HzFe5V4j7I5hV8I4wLgHxJDJFfujO6JpJb/bW3wCKofZT2Cy/tvPe0vX8
         k1DqCo3p8rXcA5N5BCY2Px8QJR31EmT+r214+i++uwKarpyHvZ6pMeffsU0xQrG/2vVC
         Imn5ySJZT9PcIUfASQZP8EiQc3puNwaVOSmDkKFfkLac5HREz056kwsER+LZEzz+LqtE
         Vrpw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797989176; x=1798593976; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hD3iiY58TbDzTzy1WRgEAtbWBlXfSOjpDSJteIY0KLI=;
        b=D0Z41laHMDeRbbVrfCG1M1fp6oUBXF13oP1UL0C/C8HKAOYzcOhbNqrSXeVLPKR23i
         jk3Ifr4CQ+PH1NMbVDD7LBt3o2U9JwppyWggIwMV23rgM2CkyGIkJKs3/URF1JNMBJ6N
         lf0mvXhtv/23fV0Abq0ZZKP4lNxKh5+NicUfUEluldP2h5QPww2/cC3VOp+YrhEv4uYz
         8O6G+cOLxQ1k749T6yGFLoOrVOcGPFPsmJmzYRwCqpjwC0thUXf7HYUjh5LOe6fLFaqg
         HW3IEYzj1yCodt499TVrS192Y6zSF96YdwuTo7C59ghk3sqhrrJTQw+KMpWi3DMT8EFR
         tlow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797989176; x=1798593976;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hD3iiY58TbDzTzy1WRgEAtbWBlXfSOjpDSJteIY0KLI=;
        b=vLZZ6Q8WsFyMHM/WhKqM72kOrc/f+zvgxTPluMT3ZGFcAb40hhDzLSIz44U/Avp4cQ
         ugcxyU3jPG9GGsDnY7sp/sxmPBTPx6pJb79e6hFqN2SfvVyVt327uUbjb3YprPCZd7qk
         neZqW6fyiQwBtURRiJBok4rYOvIHlcM6FnChMURaKm9TqKrFkGJZ5+J5/wRYyO5JNxQW
         jj+C3l8NIFGY3FprkJgo1Ctv1RyxEdpWY2QnqAEFYUD0S/aeD40/SBmbmtbq7GdwvnWq
         GvQ4lKs/MOVaT3sg8ZqlusuAwM/E6+LHsqt81xuygo0wWAC9ThYXJdjCaEnA3goNf8O4
         Om1A==
X-Gm-Message-State: AB4q+uERwqH+9bzOdgxPb6PNFkj4r5vGrKM21sN3d9OdZkxWb9jZHFeX
	8CY6fYjSU119SFBVI3N1+eeho1/kSgGHkP136q1FDX7INdiSXDyW5sWkTzR+kl78sn6hzBhHpxL
	7iWm61qXsZlSVYDPHGw3UgQQ95zDt3DRLUnSa3fFOepzNL8rsJVWzZS2SRSY=
X-Gm-Gg: AZFdTZevdLUGKJZA6es51mJhIYWltDKYpioog9ky7xabYxSTFQV6mLF1oJ0ICu6Zutd
	8iLnCE/f2WfrpBEqFspf9AY2trCFmaHviYUarCUA/81VKIZrVdpbNsfNzt8CoYgRmxByAEi3P72
	md/zvub0Q5xhULL7kIUzRua/YxgsQrK8UdaEyGwZ5nrWLBFapwG8WkSbVxS2NlD8pSqLwTood7n
	g+fU8qEzHF+gYEBzN51hxV71tc2Gr/i6Uq7hrI5Px2jIRT9+W/r9o3FjPBldNhKFwxk0xJI1DE8
	Wopof7owHHbhwtyye07WOtYGyT1myyuACN4rbugN0R+PqKxyZYPxJ9RK06EPSst4vlas5QHsRax
	x83zNE9KN/xMEXKATbKtqXOzd/oaRcAcO3OBDyt9E11Y2qyJiEO9paH4z7A==
X-Received: by 2002:a05:6402:a583:10b0:6d1:b75e:5eb9 with SMTP id
 4fb4d7f45d1cf-6d2909d69cdmr83850a12.8.1797989175536; Tue, 22 Dec 2026
 17:26:15 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-7-powenkao@google.com>
 <sashiko-outbox-284296@kernel.org>
In-Reply-To: <sashiko-outbox-284296@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 09:26:04 +0800
X-Gm-Features: Aa3M54pWOxo_sU-Q2SD6mKhHTYeyJZiDcmFpADbCPYCZckGzLyFkN17XkSK-14A
Message-ID: <CA+=0d2bkWj-EjA-dDor=-DTr_9KQVANytnQz3sV61wp1+XxsjA@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] scsi: ufs: core: Stop EH work during ufshcd_remove()
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:45:44 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should fatal errors still transition hba->ufshcd_state to UFSHCD_STATE_ERROR
> when hba->shutting_down is set?
> [...]
> [Severity: Medium]
> What happens if eh_work is already running for a fatal error when
> ufshcd_remove() sets hba->shutting_down?

Pre-existing on ufshcd_wl_shutdown() (and ufshcd_remove() already frees
hba->tmf_queue before scsi_remove_host()); Patch 6 only exposes it in the
narrow window where eh_work is already mid-flight during ufshcd_remove().
Shutdown/teardown fatal-state preservation will be handled in the
follow-up series.

> [Severity: High]
> Can cancel_work_sync(&hba->eh_work) deadlock with system resume by
> transitively waiting on hba->host_sem?

Pre-existing issue; this patch does not worsen it. ufshcd_remove() already
calls ufshcd_hba_exit() -> destroy_workqueue(hba->eh_wq) under
device_lock(hba->dev), and avoiding host_sem directly keeps idle or
merely queued eh_work from deadlocking with system resume.
