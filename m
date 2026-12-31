Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696342;
	b=yNxD5l77FgCa6MRJvVg2zYzkD9oiTNbyB0vOCnoFCmh1+sQfzGJOv4TUgxrMS4/sVmeg
	 QJlTc9JfGuZOws4Pn3aPF5/EfJkhisceJbJR60khIumYZqKP7XAy++nxnyLwtGHj6r07w
	 tJlZ1EEuNXgFBpPNtv0T8A4KjsCZa47TYnh+MpR2maS4hcdAxHBZIXbWPolRkWPFzTi/J
	 JTYseKDNJ7aoA9H2N4tXe2D1Q/DeHhCrMgT3IlPVi5CCC8uagV1z2odOj3PjulrgoTPnX
	 HU11cv5Xt34lXh08b5j5Kuoc1m/VFmPBgViDftpgkTq3ADwZ1fYSZ77f1RaCvmj1mNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=34EJmXhk2IC2i/dH8MpcAbYYWMrcdsrULv6aSQ+MJu8=;
	b=mtZno+Kr9pu3eWvIuA8FmPThh7MIdRdjWB5dNJXDlpOGS0hKriN3OtfVhZyk/FA9cdd6
	 kMgqguIPVwotdKZ9Jo6xUZF/cA1uJ+A9m8oxX9janNOy4xwI9pUnDh9S0Ll09CCRZxT2d
	 3hzAzxl3RaXvkTH13/zW0XgGF/lSqu1NZpkSyX3TtNtOcqFSN22FL1rrp2NXmv5eqsSx+
	 i4+laWLOB4B0GxhZpTF0a64QMcC/+iWlsOghWrkxQeDzpi3kQ8rInuYUJ2Dfn3um7rY9F
	 dUdSioj923mwm3ztwNGaEnVu1NBiFdkueDzUa6Phclvo3vqKKzyjq6jAaoBmhA9nzsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pD1tBzGd;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E84606A684
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 05:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E84606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pD1tBzGd
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386bd881d39so12929133eec.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 21:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696342; x=1799301142; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=34EJmXhk2IC2i/dH8MpcAbYYWMrcdsrULv6aSQ+MJu8=;
        b=pD1tBzGdCW9dx5XysyHZ3MCjRWl/D7m4JVwTmwegq9i38g/g5nm18IrY/v90CnR5nE
         AF9T26H1eqgrhPI7RmPEtZfq8OPnnjat7v3Und0L1JlM1CJ873Edb90qtQdhpQAYQf93
         92qhccpIUWcZJMTutbcDUrsLuem2qexMFq735mssCkHWqrznmpLgGjSZgx5/f2ulaTiF
         7xwcFzy/4vSfF1V2XswhMSlHVjRnSHj1jhOw1uWktWMF0J5QBmBOahwuyllwqbx1vBCk
         +BSw/KuZfmZxDP17A6opqUdch5DDljHJVEJgIY1fUVE8p/BOdQrpPMwFel2WEVYftura
         r4hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696342; x=1799301142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=34EJmXhk2IC2i/dH8MpcAbYYWMrcdsrULv6aSQ+MJu8=;
        b=zoNrEJAJKokM9N6TZ9eprV+WA4kxmd2ftfxYcCKrs4uhpcm4GYzN/MUnM5FYO/Pwru
         8xJBTQK/hSkZ7HzKUJnKyQD2HeJzG0gowM1qE4pILmXAzMPgKD4vYOfJb1V4pJXUPBnV
         IWA5S4TgYWThwCMht7NZX9lWMw0gDOUJBazTv5WgUir9x+aWyKLF8O31IsKSP7c0Vczg
         vpSu4hmGafBkWzW34z2XYpk1VDte2yxQhI5j0d776NDkafZFUStvVFnaIc66feuIMIW5
         h7JOPcuTyR4VCRd1Z9j6FzChUkZKwG19nZcUD8cNNHsX1AliXWZ4ohYmRzpvrAlKSO4W
         +fwQ==
X-Gm-Message-State: AB4q+uGGthOuYpwNhiQXAv4t3E14ZsKjirIuGiwVJXpkOpFhtaD0GuOl
	EN7JzJB3xtEWq5OoosgiQedu3kcYhGZ6g1K1f1QemDv09u00FMVnF7We6yR2qSwcT+E=
X-Gm-Gg: AZFdTZdz34X60r9dLUBMVKEMoNxswHntOhVf2IEwNMDN68QPMmY7ZdtwEM6aYs1dBPK
	wLd78u5dtDHEQQp8PWzDjKEn+HbJC9t7o2/5VLZzDSR7ywjOsk6UQUOtmaucI84jF10n0cVIKPc
	kHlIIZjlAJziMsDyFodpurBJFiKMXy0Dl1Ukqa/qb4nzrsO6qWU+wcu8zcPus+HFJkqfQUGVgDV
	3UknyH4HC4wS3pfeZpWA0IY/hp3OvtxqDQm7v+EY/lB/QHNuCoXXW3rt5Jvan9Lusl8e8hj+AMI
	seFPX+Z871ZuQ/8v5fzxSPWetm6Rg+JUbloOwgkGfMc+YH4769y3c+UXQn4Vr2m1o/Xx6WK1BQg
	vDKyMxHPqEeY+UD419sdatnWJsES+xdDp/8q2RBsdnXQWVCN0teaz5Sfqx690JUdl8AN4JFiowU
	Vp57a6iXQR5nbxB1Ehb6hR+w3gC5C+SUGkw2dN+WxADIHWQbbc7eu2s1HfpALYBBZnCME5sfxVR
	VyZNXFmXRjSNiINWkKsozD174cjTb1c+pJn7wFDWy/Q8HotgmEXO/l0XTAhtCfcHnmnWCINUxOU
	9uAwz4ruMfWBc+x+Yr8wfOEW09Pyyqgp64M=
X-Received: by 2002:a05:693c:8809:20b0:38d:1c2:d943 with SMTP id 5a478bee46e88-38d01c2daf6mr27043589eec.29.1798696341563;
        Wed, 30 Dec 2026 21:52:21 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm78013215eec.11.2026.12.30.21.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:21 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-samsung-soc@vger.kernel.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: s5p-sss - free IRQ before killing tasklets and disabling clocks
Date: Thu, 31 Dec 2026 13:52:15 +0800
Message-ID: <20261231055215.2176970-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293163@kernel.org>
References: <20261230175202.1827173-1-0xbeac@gmail.com> <sashiko-outbox-293163@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the review. The finding is valid:

> - [Low] crypto: s5p-sss: redundant devm IRQ wrapper with manual
>   devm_free_irq()

Agreed. Every exit path after requesting pdata->irq_fc now frees it
manually (both err_algs, which err_hash falls through to, and
s5p_aes_remove()), so devm_request_threaded_irq() adds unnecessary
devres overhead.

In v2, I will switch to plain request_threaded_irq() and free_irq().

Thanks,
Yuansheng
