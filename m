Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005842;
	b=ZcYCKESC0lWG0XFu0MKZ9vwJoAQNMi0mKMnW0UZXJHX6E570sF79E97JkEJYNowOmELz
	 jwj/pnaA/WXF8zKiyYMViLfpwn7vc2kRjJDIwEEXfI/Cnrv5/1xuYGAa3ugPTI7/mjf2l
	 0RJOTWyacPibOhI+UCvXDS1aAyJiRXfyBluOOwme/f6/sGK5Bg1ZkoYW/zlKzR+3J9mH7
	 C4wsATO7kb1dL0mCekF3ynERntJR8ILFBnM/YktYop+LDpiv61NLo6GNC7gwnqErYX5xa
	 K5RandteIGhZ+LvmC/LVOSEnAneDbHS1n1lnEObHd8Jdc3Bl8cZpCBCfhWRDvTxBBAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lv4Nz0l8xWTBwDvEqWtc5x+W2ZLW/8pYDlNO2BRAunA=;
	b=w0TzEOdVD1Hf53Es3yBexo3MVPrElEfsObcZ89yixNWzSENhZ4SIQvzgG92pFeUJdjTf
	 mkM9SlwY55JlwcjMVhPh525HIsoJONe7R/1PQGlwWFcXznhZRsnFavNGenQJj37Z5Yxz1
	 w3Dd7xPoiTDAUJo4Tt+4ASkGrlV0RllB7Y+WxE5xN/p65ZXwz/rbZXN2rIuwwj2z1wy9V
	 fRIsr2oMcXTCq85wXLJNJF/g/SDZpJzBGH98HGrjKXMAXNvb0yM8nsaJmbcVo3sQx2SSN
	 EyRiWuj6TbkeXdNzDLXTWbhOkSiV+d3JqBYmQmRyCHrVu+SCKAsErdQ18TjDefgx5rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q560jjIH;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D63D606A333
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 06:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D63D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q560jjIH
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db135ccd09so729359137.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 22:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005841; x=1798610641; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lv4Nz0l8xWTBwDvEqWtc5x+W2ZLW/8pYDlNO2BRAunA=;
        b=q560jjIHh9Yuhl8ec5g8Y+fg/ZFTWnVR017AUZe8shMSlpYp6HXmdcNDKRvQ8Z3/n0
         /F+YXRfOI52KzhbdKqY6ua7kDvJs7qkNhcpClNj9zmgIdHtlUWe1GkKF6vi6WQIf8fMU
         OkpD5w1tQP1O1JAlt7IPWONIQZcVZVuWTXpObVctL3sbdsu+DodK7dBwOWtwlUFuYPqu
         1k8JW/fU7Aytf/3/5boCAewicLOkLLOe8uf4nk4CvEqksXeI3Y7fWN5O4CcbS8y75M5H
         W9W4R8cPx6qyAqOouWnSgbDjzP4qy/lN6IEBbQqi/xcmudwmFNNHJDBchR8pRU9TTdGy
         PqnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005841; x=1798610641;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lv4Nz0l8xWTBwDvEqWtc5x+W2ZLW/8pYDlNO2BRAunA=;
        b=qzFOLpneXbL+Lsqy+zuMX6Ffi2l1aspqNGEDj6rW9ShY5Z1IbzZf8YCJvSJWzUDs4V
         hzOXRcCYD0q7/XnHWMTVV8gMhWAaZyv05OSFpQrLL+pLIWKPLbQ436Jz6iv2mKYJKyx7
         QUki9GeEI408+ZtLxwrlNbzDPiEa/YYICdzEtJ0qPkS1OHDANd3BG0+QkttGTBr/GIhi
         8Ji4h5f1atD+NLIZk5oCI/b2Ve0hja2AVUIWQ3pCVyrRRSYqoCeHJ5SGsgUF3ZcfAiOd
         Nu2pLaUmz6zBc07aHIYRFU+eqD3hwxf26t8VCI1qAGYp799pIWMZVFhPxGi6bu+hW+Ar
         OTqg==
X-Gm-Message-State: AB4q+uF+/VEVxSwJIxYrqds5/h7qnNSkUwVszkmP+gOVHKVOPa4coG2l
	JJWY32Oad46Ctow5diDA8vEFTYO54Rz4GOyUCvxNZ/ZTm7vVPYEZ4zw4U56dfQ==
X-Gm-Gg: AZFdTZd2JvNJnrQ/NlVWkPgLhF/aiEjZEdkkQq0VmEcG1twT3AJnXNuUSWKrJjtY/rI
	UySORog1rHsquSJCMBOhGFoXPgwQDMxyokY/CEwbMJ4ucYy7ndqeqoMg06h4udXNdX60F20fqcf
	UXPzb9aSAQpGmMf4mryleFRUwPUWPUgbrT19L53WDJ5vxMAmnSntbLCiGLkrZebacvBlQFsr8ev
	G3WP0eBTf6E9Q4Z2kjAGRcXk/2uRcI+NbISzr1CTQJyRxDH2Cbg2AaCLq6jwe4isS3IM1bf3bZi
	FzqwEwWbaMsCV+5RQP1OvPum1UOHJvf6c+8px9aP9PohFS+DmXJepq/cyWq8TdFUgEm3id3VTzV
	vgYda+8/5xCezJKQX7rJ+TEtWEZAVFdKIPTL6wikDHWxrw0tRG3X6TB5g75Zp5LBKBh5ADsk1LH
	zqpWAdFbD2tNNV3oPwQ1wX66d36wcgs1UxSnJAC3hm7aX2ENUBaBZWgm/Eqtw+m5uV9Kq37zguO
	m70yAvK2MLL79tg3ZxJ2C1IV+AN0x64xgSUgajT/J952VBcgUzFJlA4WVcG+rIgHs45UvhIzs89
	k0CxG5uE13waPU+GvUI+Wgv5cpbzGpD9ct7vAIs7IdzYsA92x+VUNmdrzTHuIUlf/RLgtc3GK5o
	dZTSt/4KTF8Ok1iVIy8ExxK0+YIDuE2vsY1iyIOqsXnqY21argEEDZay3xNCaM0fTmaH+aBu0Eg
	==
X-Received: by 2002:a05:6102:9d0:b0:7cc:32ce:4c5e with SMTP id ada2fe7eead31-7ddc000812amr1797155137.16.1798005841182;
        Tue, 22 Dec 2026 22:04:01 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm4255573137.1.2026.12.22.22.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:00 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 22:03:58 -0800
Message-Id: <DNRVVJ4PN2YN.3STX0JYHY5Z1X@gmail.com>
Subject: Re: [RFC bpf-next] Read-only BPF instruction pages during
 verification and JIT
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <sashiko-reviews@lists.linux.dev>, <sashiko-bot@kernel.org>, "Jorgee
 Kratos" <jorgeekratos@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <sashiko-outbox-285388@kernel.org>
References: <CABFT46b9QZ28K+sUxbgPEUQv=nkH5xVN-LppZGT_zxvtL5E3gg@mail.gmail.com> <sashiko-outbox-285388@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 22, 2026 at 07:25 PM sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Will insn->imm = BPF_CALL_IMM(fn->func) fault on a read-only page when
> reached from the aux->arg_prog or call_with_percpu_alloc_ptr branches?

sashiko is right. This will crash in timer selftests.

Jorgee,
pls don't respin. We're not going to complicate the verifier and
slow down prog load for this kind of hardening.
Whoever can overwrite insns can overwrite the verifier state or
the JIT buffer instead.

NACK
