Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451150;
	b=Pa+Z/2v9Mf+7LeAG9ts1bEbyWuLuzdP30Bp8/igZDQAClj+NcovGFCsSv9oVy4er75Sf
	 iifLG9LqFgHWVDxfyvC0o3MsP8NDHvC75j9kev/Qww+I2s4qrpc/BeogYblj38815/saQ
	 oSsoHiojEFtbWS+QDrwA++f9AqC5UuqgdqlkRBoHvZrm767MgqCnUld9Ykun6hPEmphvd
	 FdGdjGKjuBwscVjOnD5Dh7Dhu6v+36QbL2vxIQvq/5NaKcpnaR1S0Teh1pLUZd1TPEuQw
	 hjHgtqhRY0n6DoeOEmsZYCe8Qka1rptGm8jdfhkzL+m3i11A9Ppqp9WPJMNyUnDJxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=5pXhZSzTGqvuzbkhr+CcV25WGAgRf40MIv0bEumP6ZQ=;
	b=RUQH9E6o4prA/honiFl7/YEe4P+Gn8ETk1AX5obxzJb1yZRQcmiC4/zsMgKOSEfLNIfm
	 /xJXFrYBwJqRaWGEhaaHKRfdtbY8REK+uBUH5ZUuqwTq5tVfFZBY9QjYlv3V1Vs0aRF8Y
	 kdpTQdwlKNfwQFY7pwtnT/qY5BgEKEpyrVH1BRCwOo1dqu5YL8V//KoxL3cPagZiqjqrj
	 QrMo/X8He8ObzsLG3kxzGrSApGN+0Rl6z4fVhzhNyWWHYVvCJL7n56rWdATH38Bqk6lN2
	 uiwszAKV9kKmgfVMo69OEX7Cbzu8GhLwxldSdUDvU9RBSE2H0IwKuQVIIONEO4s79kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KA9abjBV;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BE0606A330
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 06:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49BE0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KA9abjBV
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b3fa8df5c4so774022a91.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 22:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796451149; x=1797055949; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5pXhZSzTGqvuzbkhr+CcV25WGAgRf40MIv0bEumP6ZQ=;
        b=KA9abjBVqzNclP3HD18zHk95GaZVOPhiZxq9GB6stAgtD3aYj+2Wz1fLqiOpiPn/Id
         dodLywYtVl01GD0+Ju7j6QbiWEA/KFefkHCwIQNMgsScmo1l453iGtcF7CAn10Et8tY4
         NFS81lnDsuR3Gp4ELtZlK2gkkiBF6nzcrx6PcZ39uTBMwJrbOA3Arvl2rkVM6aiDDE5l
         08vNGdaCKogWTRoRXlDP6K5RNrP2oqrK5IhT5mECLMwYr2NY+syWvNIdSOqd25SLU46G
         VVJBLqXaLHez1/Duk65gSwjGfroX4dWEeGSXdlfc8zSV4oikFIZEIOHodt0AYFnl1bK9
         3VoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796451149; x=1797055949;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5pXhZSzTGqvuzbkhr+CcV25WGAgRf40MIv0bEumP6ZQ=;
        b=CGCDzH+xITx9chjxQUDAFUUqXkhe/5j9RDebtfs7y8ogXq/iYaqLTIHkk3jO+XnmXI
         fp7EDdxpdofD1bGWtMHkDQ1ot5mib+R6DMPqS4spog98GX7LbPtfeTVrXwqoCZt57Tnm
         kk9bv5CxcTsvY9Uwi8Sd8z5IUqw/BZiX/huiaT/rvK+jTiQY+5R8lu4t/2YqpLrDjGI5
         BWnkXGigbNX2FRwNmKwoqe1eA6c5brYUkOuG+LMxN77AxgBl03B24YKr2736grIEXS0J
         o3pLNfypkeT5Jz2tEQpo5QpJ9QsNhWgpHpHBCqE9vxKkLA27i0wtPdNn+/7QV7ZMOuXM
         CQ+w==
X-Forwarded-Encrypted: i=1; AL+hErF33wYThCQlxgpIBq5AviK4kr9I0exjjbrqd7j3uqKR/RagFr6y+Q0K1x+riZKneYUqZzNEpTj/zj5AQpadKx4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFiAAYG+2dvy926XOVRCliXCrojk6w10uHXa1QHRTmLLV9RCxVA
	bUnyekYd4u3Bewif/C16xvaElOncpyXo9RsprunJKKtOOX9pElWdc/qr
X-Gm-Gg: AZFdTZccI+VqW32kAifnVUbBv7cLxUE8ihWrz86eMj2RuMKYODUJgulTGFvXOLhxafP
	QxC4dg0p4daZztnVEJLInTsGw4l0/WSJ2QhIJ3nmsNE5dhEgIJRh0WOkDBrJRKVO335HGrssKnK
	A/tRZ9ZXksIQ+cIaToHa25/V4MUUgblGZRJ5LLctwrgV3/Cr5vNfY+rIg48Z2MsBG9XWM24lZMm
	ORkAN4UiY5i5Kn8wV0nP5djV1rCkZK+WMVajfKWJmUEKvsebu3YQGgNE2oplNEu899O/FkXvJpG
	MKy5S+zb+Pz/8qGbCGtz9a80SJregaZfV98j8VRWGBlU5OuMj/JWvmLHl2CgHFRbxuuF+bnfjgf
	tCzDGmX/26rK8h1CNzXSsBXFjzYXJjglY5eI1v+dFhMA5CGepgVCQrpdf/GFgI0Q9wx+MvNVK6E
	FtWEUBJOB1brLkf8piEmxJLYSMrlnwaAC0lg68dbGittKD5mCC8TxHjFbv+svVNow0a2vuYAFbW
	VjwhIzwhRBkfy2lXsSt6H5D+8c2KL4ZixF1P3DRVsmoWms017W0ggNtgGaEsSirqXKvcxhL9qBt
	D77lOhV/Gb4AzDPvCjzRjRbADZvbcnuFy4eAXa2/U++E7dmkfoenHLi78nY1gBxcbxaocaUwsEG
	Enmnibsh8rHY4peaLlCLbWEwujy2HNSYW5tqL9mj9BN7zkqOVKbX6Vo5f8iyrlL4=
X-Received: by 2002:a17:90b:3c87:b0:3b4:1877:8d31 with SMTP id 98e67ed59e1d1-3b5e06a52d3mr3683996a91.55.1796451149511;
        Fri, 04 Dec 2026 22:12:29 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm12777293a91.5.2026.12.04.22.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:12:29 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core
 counts
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 17:11:58 +1100
Message-Id: <179645111811.67880.3345962964296795906.b4-reply@b4>
To: Guenter Roeck <linux@roeck-us.net>
Cc: =?utf-8?q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>, 
 bakshansky.lists@gmail.com, linux-hwmon@vger.kernel.org, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev
In-Reply-To: <94a95c13-f8f2-499c-9ebf-ea78b1d128e4@roeck-us.net>
References: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
 <sashiko-outbox-250056@kernel.org>
 <179639723863.189176.13371373187896915542.b4-reply@b4>
 <94a95c13-f8f2-499c-9ebf-ea78b1d128e4@roeck-us.net>
X-Mailer: b4 0.16.0

Hi Guenter,

On Fri, 04 Dec 2026 12:34:41 -0800 Guenter Roeck wrote:

> Please do not use the "old code was bad, this isn't worse"
> pseudo-argument.

Ah, got it. I'll avoid that.

> > Guenter, I can switch to kvzalloc_objs() in v2 if you prefer.
>
> Please do. Ultimately, the driver should switch to dynamic allocation,
> but that should be a separate effort.

Will do in v2. I can look into the dynamic allocation separately
afterwards.

Thanks,
Aveline Noir
