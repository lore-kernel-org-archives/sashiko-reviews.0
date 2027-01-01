Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762728;
	b=U5eOEsHkoq7NHk6GqGAiSbQKALYiRT10R/BZlj6bJdGF9F9vTms51/MvixEFpyVB9YUr
	 rmM9kBZh4tRGildA5A+hwVAlXqyDbsLIBDpNE7UB1xls8FihEypkFxikh4oatFoxWCjb7
	 eO6ZA9P0tdS52aj87OaqXcNiZceOGliVmkYzjS7ibE6ohv++O4odeV+UrepsRsBaxKpWS
	 DQ8OLl0/5ZLK38Bwo6gH1FcIDUE2n3wpUqZrrJzt9BaEHTZXAb767hJksH2YE6xOB3zzT
	 s/0Qc1K34ILt2vffKDbskwUKsAQ0AEe1TH7iMKeJEi2P6o0HlrBKiGxs2CSssgEsxOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2OFG/FgivHkDwDuwil+MmKh1h6prOk3OOQTI3Y9HsBs=;
	b=dwzHQXdrc1l3fTQONvedsIM81sw+oWvu3NSOwo8d2F+mWNb8gVhc3BHOZ3mmN6ztwoOy
	 hZI1Dc1nTUHzTNCumJgT4w46LejO55+27KiA9D+b2yFlGHhelqIxFSMeFyBVvL8oORzIp
	 A0/t+E0VabubqhoIq6IhUukzjvv6/RU82UcLnIWyWhRH1I9d9CGo6DjTZmTwAlhTmFMlc
	 zD89M9vQYqs8Go0olgf0SIziVJNrGNF6bmAS4wDxwbEOgAapM6Y4WH1YmXJjFjBu90Pq3
	 oNTiYWVzhrPXXGkkMzkww0ey9GHCfCa7DLlQXrm1xdtxDGeKklabfowWPDYNWrEc+vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avrefJXY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8BC606A683
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 00:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F8BC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avrefJXY
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5a9c790146so153781166b.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 16:18:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762727; cv=none;
        d=google.com; s=arc-20260327;
        b=Fn1rByNXAkx86d141a+kiTR1W6Ogz1mwMJ4H6NUxUGLwCdBHYyl7g+0elomZ7nFl7j
         9LOQagM2vYRqGLOvC/gGbXaOs28stTr/Gr3I06m00geN4BWC5hnjTpGRQIwTF6kXlRoN
         92U9m1aqYxnRdLuI0ARRNBA+Ghk+lKxZvwc7iHAO756f7rrgoIATY/KJVblUYHVExXsM
         kjoBGb1kDXpLEVVIK/SynFBbIVMIu7lob7KpCcqOKrbppwtvHDDc0DLgbmRcOU1wpBiI
         XPUPRvBw+6mRC1HkilwoLAmD3aX1SgRQx7ZEtJP6XjPiyzrABMGyzETn3+UIQ3YBvGeB
         sIAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2OFG/FgivHkDwDuwil+MmKh1h6prOk3OOQTI3Y9HsBs=;
        fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
        b=E3cNJ+2gPX7Cw+m7iNPcLgstK+zIIQFOe0qvIT0vlZLIf60pQUdvkvKVa3HHGmLI4I
         RDwMZsQTBORZW+0p+aJUnnPuazrafCI4+vpfE9x6SS3hq2hqHMuoIcKRH5BiGYM7xu6/
         BkWZcwycI+1EgH/vxw6ro9BVIT0Uabvjy2ffgMjdI9X+NztRPAQq2NEB+/1E8bXbghE1
         N/kYq8eXleJLdVatq0p+qf4AqviMz57bR1mBgh8gkbmrjU7q/0Q9EZgUVu2ziOtehLAO
         EXzN9d1Y3N/KolW6OfIGZb+6i4UYLE651HM3zU+doSuJ/+ZC3vO6s1kMLEJ7qN3qt21f
         SvVw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762727; x=1799367527; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OFG/FgivHkDwDuwil+MmKh1h6prOk3OOQTI3Y9HsBs=;
        b=avrefJXYZVT0pCM50Y1LlVAsUyF9rjeGv+UI6zuZ0SR3GY3biHleeIVT11Ibvn0o7d
         xEmtj1bXoivBP14l5TPe0c+RBfG5KrqebPRsJikm7fwXDEZGUUYl2LtJBJYciJ0Cb4Bs
         xqjhGQ/AlFNkN0moKpTr5nTY9RBK6A5ngaZ20S8Y/f3hbTsyDZxknM5E4y5flw5/CbCI
         lX10mMJubELvPxH/f94pnNfVFYQXGlDXR7MmYNzHuKcX0x/5uyvY0+bvpMahZ9DX7uo6
         BuaTRgf9RjOthyZEUkURmxutrIpvu0mwHEgOqlxHZTt2PfMQur6Z8DGNk44m8Z9sk1T8
         E3wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762727; x=1799367527;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2OFG/FgivHkDwDuwil+MmKh1h6prOk3OOQTI3Y9HsBs=;
        b=nRiwjp5Acs5W8zUEBubMOyObRY6jbQ9xbBwfcNwvTfsMrX9DMQUub48Zaix81nOxqU
         I5BCek60O0ZP2Bd4QJxQN9EDniM9cpyTOolKoTPiS4zJ6Jmz/uYZ4JSg3lwiQwwr/1/V
         wZf8JTcA9atQCl9/cMKV9w2KLpWVoFzYpQzZbzPp+viM5AfIIrd/IVFCSXU8tv/OzyJI
         SU2E1P8ip3cM6ag2VUYPdAs9xfSQS2gvz3xI1EX4SSnjsVpQoED8JXo5G18TucqyMhuA
         mpOTuQ2E8eoe8Vnw9KjCdMduCXHNM+JFrMGXABcAJLLtXekojAh1E/zT7LffE+z6Ocwb
         qpqg==
X-Gm-Message-State: AB4q+uFu8hS6Pc+u93hhMaDaCFC3xIn/MRxUT/7j6qvReZH4JAd042T3
	4+wn+/GWCaLQ/GVkTxSQLJuCosMVubIWXPTPVyCB1C6n6qHUsLUhcsJBgpKX8If2FFIAWcmlRn5
	qKHRs/4PDD9F+Oqco+tsiU9mq/qkQjxSjzchJ
X-Gm-Gg: AZFdTZfBUU177/4PY8Ch5FlZza5O0XGa6DEcUWG6HzvagFMwhIYWuMuetzpyH8BaObV
	5L7wNCccaNF7aVOC7cMEUxF+AcmGTqJDVMxkxhfOm9dz2Qt3BSDqMzwBw/N0XKvfQ3qLiseU9va
	22KIQcMvJe1/SqpFohqxpXSpQtp1DITdVbml8t9eTJhNMjXxHPciVC2SJdnGYBD7SCWWSQp/lqG
	fPNKt+GNNtsiBCpkzH7P8GK7r6cv+5NaUNlyJqvh30HgWCkhA3wrFAHdeticcefVhES4bzvqtQI
	IY7itw+q8IctK68AOQXjXiEJa8lJkn1ozPBZjc9gLAPyJSeoJit6WCsIp/awsUZP5iH/1/k2YY8
	0Huu4USXg42kjK4e7Ld9tA4PTxnY9UBIQEcN8slucX+/ci66T4zJioDPnrDw=
X-Received: by 2002:a17:907:180a:b0:c33:ca5e:8ddb with SMTP id
 a640c23a62f3a-c59ea81b8admr1703988566b.28.1798762726571; Thu, 31 Dec 2026
 16:18:46 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231235923.18841-1-operatingsystemsdepression@gmail.com>
 <20261231235923.18841-3-operatingsystemsdepression@gmail.com>
 <sashiko-outbox-294335@kernel.org> <CAFGNeahQo_qxTvPo8sBL9xHW3a7rO3dh=pNfoy_dCYGP_a0Keg@mail.gmail.com>
In-Reply-To: <CAFGNeahQo_qxTvPo8sBL9xHW3a7rO3dh=pNfoy_dCYGP_a0Keg@mail.gmail.com>
From: Gabriel Gama <operatingsystemsdepression@gmail.com>
Date: Thu, 31 Dec 2026 21:18:34 -0300
X-Gm-Features: Aa3M54qAbbl96RGXfbPmImgwCrQeugPh1z-aNAqOg6phs67SymzsbzDACuWUO_w
Message-ID: <CAFGNeagRMnCGPzHx9uz7AF0T1bJH8MjHGXc-Mrti8L-PNkpv=Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/gma500: Register passive Poulsbo video decoder resource
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

This patch is in preparation for a larger series adding native H.264
hardware video decoding support for Poulsbo. The V4L2 consumer is
currently under development!

Thanks!
