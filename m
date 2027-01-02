Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896875;
	b=1FlnhuO72RZfscVKnMY9UwAmaZAEivKJVBkV4x36i007sS1apMgUuijM+Y6jsJN5cDxY
	 odBrKV3XvOd544SZMrgW6WmvC3Zf352REo2ugPUryC3IyuIZYCVjwzyzOSzH0dh98QdzO
	 RVvLCRqF/tD76UJFiLwX30p7PwO2xDUNr8urBflorxbgmjZWp4nT3QBtCuqNsPdDHZ669
	 ymudZFyDdQeLnoh6iyRenloQW8zuD0nSjfiiMlagOuRDJFThr8aviHaM6t1uXRor4kd1j
	 3AmbdGHY412u+IQN2VGLWHUE5RzWtQMuY0Pytp6UYACnzFIwDVm8pHfahnwumDhadbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QxByw4W9RezY+XOb/UUjzo2DG2pjVVmSNDEmkmJX2d8=;
	b=HGcfyAKe3SrEoZb01dQJ+Zzw6mehL0989uiDoqVHhJq0NKYo/SjHLTiRmvKP52naKbdV
	 Uv/9wKKT/20RD+LXDJMBT2xMKUxsQakJbDs4Zcr5xfyaGiwuZJuaIG6SpBSpxF0kqoCDO
	 hGlAMiARvM6WIlgWoPMwIUuJVPY/iSTpu4ZGp450xQl861gIU5okYAbYd72HckYane3Jw
	 B42PsmC4VimswGUNZSXHhmdW6tnJygdKoa/mPx/PdaVnH/uZllPZ4jD8w9GLGmGJcRhM+
	 F+ezrzduYB6rpK75OO99o/TrOOhFWEHhfvglkzzXEfKYdVVcmtBM7hcAuG1wLRCegnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDrE3FJc;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D0D606A683
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 13:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D0D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDrE3FJc
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-591a460c1c0so2091885b6e.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 02 Jan 2027 05:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896874; x=1799501674; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QxByw4W9RezY+XOb/UUjzo2DG2pjVVmSNDEmkmJX2d8=;
        b=sDrE3FJcd31kYqyYb/IZCUv5ZteGLqK9JM0TXmjEFGHH5mLonwLSM960Yzcg6YYSQ4
         2TREGIWxxvaBBAE8CiDQ9zLDB3yKX9KxwAgAhDNNrcYh9o7jOJtpFCKpQqk3KRxmzDCG
         lfqQTD9o2RiWKK6871F7LhjZy8BEP/EfK5lLa+kzHQgYL0taZd/c1YWKfWtlayZl8VRW
         wsdAmXFPZveUv3NMsma/lOmFZZyOn5rIplVFz2OblqAVdMnPMYYskXAhb4rg43Xg1yVZ
         SoaaWexctG6jwLix8tZ324bOK+gAHhgVdeOS+LDWHR0FM1Bibn/zgljqW2Kmq+GDKGYL
         6zXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896874; x=1799501674;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QxByw4W9RezY+XOb/UUjzo2DG2pjVVmSNDEmkmJX2d8=;
        b=QDZf3UeGcPLim9nLTznMxFMW5WUmt0nkXO1jgiQS69ek/v9CM1uCj5Etx+02tsb8pu
         OmNRmT1y98kv+zYSjmtjGPuCu78T0NM4xba65EplnBt015ug97imCom386fkXPvt8ffq
         lCsZKJ662rMRSGxE7yYpgzdBa6C60iiyPmHoZUs6bNnJQR+hrBcYRsz0CVTiqq6lvwz3
         sl2+NeThpoyfsQTnEDFSgs45hbXaDX5BgYExs1UVAqTiIjyhDYco/MfYxKb4zlA6rH8w
         02uwaf8H4IYvLTk74IxPGmCFFiMJCxRSUAwLPK1LP/oLK/zXaCEqBmqRvHcvE/JA8miY
         zW7g==
X-Gm-Message-State: AB4q+uGcfwlKhpMfLyWW2Fh3vctFqhYQaPsBMMq+4a8zvJ/HqQ3fx5ZI
	SOLSr8qq3O7T115xhl3Lpq6g8PE6bb3K8n9ZiMwW5WFpSLx7NkpUu8FYCmZk64rgQ3A=
X-Gm-Gg: AZFdTZe04/dmgLZ2TcjZwERgS2XYdifjzVPOsU569eB/+4fpsRgFunWoF+fVGdNfonN
	7lkGiOqaZgduPuAX5os1DcqPdY8N0wxPoRjfpewyifWMvgt1uqA4rpzY3xExDpfUzkdIaoXshnj
	K59yiEF4LatUAcJ/M5rqDclq4S3ZkTUNPintYdjyX/mu/ahSY25q5L0gPhMcjPXjAIji8Wz+GiK
	gLxNH2pA00vLhMuAlhvxBREvxip24CPEOOofpopg6XYNqFXdDl3qAP99rfnjkQc8N4mt5Pxd+X3
	48/KlUjPy+AJBoFqePCGWwg/CDKBtbj/zvtkDB50qBNCUcL8dQ2F11dNmkfiA3AGWmbCWGuBApD
	m9fd4NpiIdVQtsmdX6poMArTUL2Aad2DLadqmk5WtSvQrmzyI4Qc/dYEe10yKWnjgJG4W128658
	V3WDt52kTPw1FV93HWWrJND4R7Vp7wcN7NjrRl9YeKvjYfgcTxMCfZ9OovqB66Gtcc8CI+W9xS9
	OP9TLkiOc5+FTbnzm6BFWD0zB8NBzeynuTnYyQEDdAlgX/0cWhF+os7EXSygBYA1Led8y3w4eGl
	LhjLIgPYIjikrbizXGj9dO8WzpNsxzmqKBvmy02FNzi+7jVpRy1Cv3FhnhGm00YL8fflaYSQ/o1
	LmIWqhOyw7Da1fjJvdjP489iRzcJUaWhf57z9j+V0E3qW5yWajPG2fWkb
X-Received: by 2002:a05:6808:14c2:b0:580:87c6:877 with SMTP id 5614622812f47-589a2d4062cmr30791805b6e.26.1798896874194;
        Sat, 02 Jan 2027 05:34:34 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:6::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm28088152b6e.1.2027.01.02.05.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:34:32 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 09/10] libbpf: Add ring__new() and ring__free()
Date: Sat,  2 Jan 2027 14:34:31 +0100
Message-ID: <20270102133431.801732-26-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-293044@kernel.org>
References: <cover.1798645332.git.memxor@gmail.com> <602f792f392f5c9c4a6a6f251e3f3d69ea04862a.1798645332.git.memxor@gmail.com> <sashiko-outbox-293044@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed Dec 30, 2026 at 5:11 PM CET, sashiko-bot wrote:
> [...]
> Should the error return paths in ring__new() use libbpf_err_ptr() instead
> of assigning errno directly and returning NULL?

I followed ring_buffer__new() and user_ring_buffer__new() in the same
file here, they both return errors as "return errno = EINVAL, NULL;".
libbpf_err_ptr() does the same thing, it sets errno and returns NULL,
so there is no difference in behaviour and I'd rather keep the
constructors in this file consistent.

> [...]
