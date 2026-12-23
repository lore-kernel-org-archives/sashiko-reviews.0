Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797990827;
	b=SCdwS0YWq3ZzXc8R2xzeJLZMzEZerDl2Txb85h8tyBJ9IQmZu83zWqjpuMf27a/E8+54
	 CRZNePz/mI/jaqUGgzL0ULbpNNVckY6/ehFes2djNqhVnEcLZx98eJ1VX1Hb/4o7280do
	 lQ6eYHi7Tecf98FJL3BsFJjUjZerNAi7Tua8wHZPcHSThXsBW/8Or9KKe6/JNvANDUM7q
	 xcz2d8AXGzhcEnJwQBLL1Yjz5F+yEGOyaFIA5J7/T3nRt/pm1pH0TsGEFdHR8/fr1FPtm
	 uum57Yck0wbNriJN5xaJxhLQQjBdtCd1DmYp8wUFYo2XfiFv3u3gZzKZ6tmceTayyuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=iZjpQSk6Ut3C4SD0zezPyUIdVmh0i043BFxCRqOHe/M=;
	b=Wu8Dweoxu35z2n24B3M0v31rfaY5BjumQhf2R8wgJW1N2PXb0GqZKI3SP7RadK5Vp9ns
	 DiIgIUgnVuEBIhkp/8bdSBihovLB8i0S7l+gxmR++8JDfcQl0QMhoRk6vGXwrJ3o+ZRPM
	 0ih2rIB3kVIgOYPPBhbBgMe3/MT2nP/+pJAJK/KZGzxkjqs5LQ1kkJG4o+/YU659zKiEh
	 nCjSaPpgAEr3DJy7JWle3oxAgjgFY2vHZsjRk1mJOgUcDNfjVVCz35cKJV4ETZtXqKtrX
	 cQDJ5mCwaIvdKUv+WBnpegRrb0eDruBjeGIaRmsqPJmQDGX6jeJ26c606Ebab4nsn9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I5g+DMeF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40303606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 01:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40303606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I5g+DMeF
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d155ead749so19013a12.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 17:53:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797990826; cv=none;
        d=google.com; s=arc-20260327;
        b=NTSBdKG66PXIUPUmHlI1lqi675o57gcHghEOZnzGaf7CFWrpZDAnGJMOkm1nBfPG/Y
         ozrsYxUXEjtblXIFriuaPTEOSxYMC9TYQlRptqb86lRXuFTKEEQNDW4b1gH+HAGFdBWu
         B7yPbRUj1QEtYN1gqQHhG6b4xXGXQP7UOHiVUsGw/LKBU9DgLcOd6rDE0M6YHgqZ4qvp
         dD5jpyn7WXEyUytCq6HGWcBKjJ+GuqDvy29mQDDzgK1JRCwVmhAtqHSAKdGykQIUQt7z
         KMhAeVYMTqnp9Nk5zYzgQ7PpecIfJtxhUtmZd6+aJsr2Nvxrnq89ob1zZ3fNQa/SGx61
         Rb1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iZjpQSk6Ut3C4SD0zezPyUIdVmh0i043BFxCRqOHe/M=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=Qb4sAzuq8cy7Uo1Des8dE3mG9uHouyelvjVDYkpSVq2rOyBuRqqssf0PhhvcbZqVtI
         mOmzlKANbOQazUUeEhFetiPDlWSBdGOvyvtseV1tZaRi4q/0hDsBWoybOMdYoM+T8v3c
         +A6nFdlhDPO1LK0yyHXjz4dpFVESnwlFC7IwjVmHwOUlw3gyv4u6VOcKN0h4+qfnVbBy
         sK8ISz6RManhQzdRv6ojRGAxzW5IBdMCBInzb4Chq+s/QfQAhRVsqrp0fXvsYqVXFL2l
         ts4TSoEfaer6QjjAm8Jv9Derp90Ng0HFGEZK/A689IwWYDmc+MlArMSr9PisuQ8BZa1R
         1Ijg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797990826; x=1798595626; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZjpQSk6Ut3C4SD0zezPyUIdVmh0i043BFxCRqOHe/M=;
        b=I5g+DMeFPmFnMYZ1bToAzLSa3mcwJXwDbfzeIxBT4727ul8W3AoqCtwiblQ+yFn2Xd
         Pzt0Ynq9rD4Fn8D1bs9S4n7DrtM2ncIunJcBp94M2/oaXwGGm419A592TrcOVzBMZJZh
         h69Sv4r9+vHdYZqRf7x4TyNli3tIcKeuhSDNleEzJNu6TNgJXZ+7olSz3bYXQm7ll0Cm
         SzgBK+HjrkvZvvcYCAcP/RR3Xa2zSt6XxIWOovUAVdXoHoS5zgvE4FhHwTbvVY+DQvpA
         KkUw3RFxPA6BODMgSCBta98TeYLCSRk7dg56DV85opqH1TcYkYHbsNsjTGwemWgfyUsm
         Sb1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990826; x=1798595626;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iZjpQSk6Ut3C4SD0zezPyUIdVmh0i043BFxCRqOHe/M=;
        b=ca3GR9B1EIPeBUWIzKc9030VTj0opP2ZKFnYcGxciS5BVH6OHrrri/y9tu4GE8kwKY
         ly3BebJkEw0lA+DGv0GkAhydwaqnG5CyeV6w45aIhQPGrSO4GQTdre+OGbwR7IfIihao
         6mnCqMZwterfvb6nSSUyQdTAUv80LzaaXpREC6fBbnPIX23rMRCdyU6q7O/E0KQ8ZE8t
         b4vjSDbhhS4MbUE82WjVYjohClXloQ5M9yw0in91tAxIo5WbUUXKTLKrow00CnUFp5qu
         J2U+gMZcl91a6hd1qQxfH3ej0po3dUqrC6h2vzR4okjR34e4tmkbqRwaLp3j+q2eiDcV
         oVgg==
X-Gm-Message-State: AB4q+uGc0qPfMxpN2ShzxzPSV7Nyq6UBwCfD+1cDLkneUhlGZ6vqIvBk
	aiojmt1er9giIWjKjH9XOWmruePR6v2RhyEdRcHn5K49lyfrhsbo2nVH/oO/f9WqERrw8s9pBat
	TJU+BFrZYWxbNqd947mPmGINEhrKrYhEPrASHl6fquL04PD45ezrOfUFbGFI=
X-Gm-Gg: AZFdTZfr3HZCmqpjXvHgVVnU8ekgAM2q8rgHKKfPilrQc2zCTp4/6E5RWynGL7CKMPp
	SFOfZOO4YozjIbNt6Dw3KRAUomBK8mBXyvkw6gCh/jHw7uV7cZCbEObctTXJkFk5UZoFu+JR31o
	A4P2nZ2FHvtG+Jm6rJY819R5oQK5LxCAOAVuR8U5mhijlkXIeqmokkxy/6b+PRdbPP+9eX6A0Yi
	Ryz+iTepdFyxg2wmrs+DCctm3Ac5/kGrwgbXkOIm1jNkbVQX43fye0rItX5lbHDIUMZk9j2/QXb
	UayRs2+5wFT7IOHQaQ+hGNd6CrkFy4/cnZXb6fZLgcS9G9sM9N6NRgIBpXMa17RMbGyJqqTT01z
	iQU+AyGncwkmMb5R0YWo6vA6G/MfslTFR9GXXOjzmyCCzKuJD4BmPMQmTE5E=
X-Received: by 2002:a05:6402:1ecd:b0:6b4:597f:50ed with SMTP id
 4fb4d7f45d1cf-6d290bd2f1bmr114573a12.5.1797990825184; Tue, 22 Dec 2026
 17:53:45 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-6-powenkao@google.com>
 <sashiko-outbox-284264@kernel.org>
In-Reply-To: <sashiko-outbox-284264@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 09:53:33 +0800
X-Gm-Features: Aa3M54peVx_Zc1mP3Z8Bm6yZv5poD6D_QLIBZeJQV3RhkOR7V1-ZtS2FoDRORiw
Message-ID: <CA+=0d2bYPhL6+XKm6OxHuCdBr5W_nq6xxmH8h6YjMTvEm0wAKw@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] scsi: ufs: core: Fix clock gating suspend hold accounting
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:33:43 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> As reported by Bart Van Assche on v1 [1], can this lockless
> pm_runtime_status_suspended() check drop the clock-gating suspend hold while
> a concurrent __ufshcd_wl_resume() is still running?
> [...]
> This is resolved later in the series by commits "scsi: ufs: core: Disable
> W-LUN runtime PM during error handling" and "scsi: ufs: core: Activate
> suspended devices in PM error recovery", but leaves a window for bisection
> and standalone stable backports.

Closed at series end by Patches 7 and 8, which disable W-LUN runtime PM
during EH and remove this check. Will check
wlun_dev->power.runtime_status == RPM_ACTIVE under wlun_dev->power.lock
in v3 for standalone backports.
