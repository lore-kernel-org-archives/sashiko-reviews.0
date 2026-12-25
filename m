Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210225;
	b=qmWMt3SHbid8LUF77iQxksZsjHtUiykfMnCcNZHVE96HYsBferr7UiCqeK6oocPPftda
	 uEiJC+w7VE8TXFNrz2XIp+UWEgyMpKu1fqpK+Gnw7iL2iNGOFRw6BqnfUbrqSoiSdwjx+
	 86x8T8xUi6zan3OpZsmSfEFRGtHICmFf3egs6WpSwZWllTF0shLqkYZqxOE4Ql+r3TMgV
	 xWSfh8vjGalxgTikz7GHNau9aAj8BuZH7AG1HJvC21rJ8/gd+PeDnBOOYyio7x9Jto/dF
	 clObDdTznaIGp5RFmD20Z0aFNK7xdIkh+/HQL6hsnElTyeYBiTCS1ROgHeSSpMTYevA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P7onw8/TaygktrqTeCluS9/DGhHE5fWn9V1Vs7ramLU=;
	b=Jlf9hr2GpwiZQZ27+jmIhexxsO8632lVQmcjVJUh2sftNzT5nodXp4QDDF7RR5452I5O
	 gUDsBJPoKw1T77iWoZGCO2mPQNmE1Oiw63JvljFdnsYYtn1F6mRdexSQWZv9/czkgih+z
	 pYjCJsOoEXFySQaaouVDXaYTy1Bn4ysTGZabfM3DpD+iizK6vzn081TOBSHObJDgunUU0
	 aUkoVwDXiE0mJsgGetvQpHVwd2zzIsyKBec4QnYCS0Sclpy2hTLWI7zYolohokAD9Z2Gz
	 Soj7YwYfE22vnDIZzQZxeG0rY0Y+I4fJm3nIJcZEbv09cmN2fkEvVfl/B6SgmXGkGxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=ugBwuh+y;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FDB606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 14:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83FDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=ugBwuh+y
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso388396f8f.3
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 06:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798210224; x=1798815024; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P7onw8/TaygktrqTeCluS9/DGhHE5fWn9V1Vs7ramLU=;
        b=ugBwuh+y7nyHfPkjatEHpk4d8HmShxpkET1oUq01XTgX/3AHw19xJtfknYV1E5TW3C
         TxSTSE6u8mY8f78BGlJ7cLg0f5pJxinmzc2n9dRk1w2A36fYvUyChM2jEV2J+ibgGxD0
         fIURyJwGPgA3UBgYSuTbLMgKOUe+gXbd1VnqB9fQ8lPQQwcUYY7/P+XhocXkTaWsjO6b
         /A0W1iwL9AFJTerjtFDrcwK9IY5Z0Y0M1pyomxp/E3HGtfpQcBDI9bSC0savCpnjqhKy
         3lZbYa70YmmM4rGEgvDkxeab/4Z++ZZcJMl/Wsz13N8aZ1yA32KAo8ogvTu2ttPTNvSV
         JUMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210224; x=1798815024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P7onw8/TaygktrqTeCluS9/DGhHE5fWn9V1Vs7ramLU=;
        b=cWZBnGfZHkbfKZ2+qGcLzTyINihvGiHjfxMyIGyVXK114Qfk6cjBgKYmWots+UXx0N
         ObEv0M2QldD00ZnAHOrlOQyMM71HojtwWJnakTzzUOuHxq2Y4X6VKI6tSSD4ocq10xwv
         cNkx3MebW7ARCFbIVnCMYWrIUx4d1GDV4gdAZYDNwrzucRUwGAa0l03njNXQal/9ieVq
         2oeKJeNS6DY0Zs8Z7OOVBSEDlXx2C93aQrT4WDV1HXOJpJ1zehL9G7sRpVs6Vz0R58uF
         fQV+p/QgMcubfBfVXQzv6zuwp//2dzr6RlStHC9rPNLONcPgC+hqWwPBRptaUhgTrlAu
         JpwA==
X-Gm-Message-State: AB4q+uHz64bJdUmYfWARS0dWw3vJ1hER+P517Of5CBolY/D9p7fyucZF
	o81pHRz3TW3JVGtpOHDfWpjwh37S5LJQ1PNhFyq570qukXBpMjHXm0oaMCVIZ5aU+758kanG7kQ
	d3dpMjDZMS28=
X-Gm-Gg: AZFdTZduyd0CA/ZFH72Xdk7diG6jmi1e9t3APSbP717axA3n5Ta4DcBvzWSRUoYI6jF
	/6Zi69Ppw0wffCN2E4dUrnCwZc8qL3cQqVMbd/we5ieSh+vycPn8vg8rrrSGwesUPLqqXAecKqJ
	ApWnvoJ52Fe3n4xX+gqggVSPeAzTF2NZqSW7TvCo31XNnHCGVUNiHm5wRByGkXyU7i65qmPhLpA
	ND3eDVwH9ktO1SuekBJkjWkFXPr76dRKEAk+jRsS2aMgIAu+Spw6DOPs6AAmix1rvgbuejZM2nz
	7wr7gqkdTBzL8YcDv6+r8Uh59EDxQQIz/wtrTKjUtAyY14UlC6Dz6QyVPokLuaEq1JB1owZ1Jrh
	kC15Io5WEpYGBWcqlPqCdWFHKfnsA87vdxUzkPECfNM1YuW9juknkJO+oBwyGQ4UW37bqo/N62E
	ZzR+UCngyfHBc4EhvWIdM0qg8M6akC2wCuP4ctF4GK7WdAi79sX/ZDrhtSya6cP3BddsX1b05AI
	toU6jIGhmBt2c53w0fY9WvOP4+87cHuwOvl1ZpMQAecltrEsuL5ume3IXd24UIKKNW9+spWXRg1
	TfpSHuK0iICNSQ4BMhMgBvIYuNYXnLgXbaAbvPKBgUjOs6l7Jlu0oHU8OxDWX4vHnmfuKIoqtJe
	zzdtL+a2dB/MY7jwOa3tNrCtKuCHwmEzWFCtcPKCvoJokPWkGxSuEopdqjj+8cHtf0EENqn4c8h
	R7FD6wADlGEl45inAM8apWJOdIDmSAW0nG5kCxAx9ujWPByEOL6ZZ8LabjMK2oZqnGO5glZuwQ+
	NFiYVY=
X-Received: by 2002:a05:6000:2285:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4effe8c38e0mr18938111f8f.11.1798210223811;
        Fri, 25 Dec 2026 06:50:23 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm23700999f8f.8.2026.12.25.06.50.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:50:23 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 08/15] bpf: Keep the difference of two pointers into one object
Date: Fri, 25 Dec 2026 15:50:22 +0100
Message-ID: <20261225145022.27189-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288277@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-9-sebastian@sebastiandrazsky.com> <sashiko-outbox-288277@kernel.org>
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

On Fri, 25 Dec 2026, sashiko-bot@kernel.org wrote:
> Does this early return drop dst->pkt_min_len when falls is true?

Yes. A loop over the metadata that bpf-next loads was refused because of
it. v2 keeps pkt_min_len there. The new selftest is meta_start.

> Does comparing top->trip against top->loop->peel_cnt + 16 lose the 16-trip
> grace period during peel-expansion passes?

Yes. peeled_cnt would not be enough: trips that widen only a number use up
the 16 trips too, before the first range falls. v2 does not compare trips.
It counts the joins that made a range smaller, and gives up after 16 of
these. The new selftest is meta_late.

> Can passing BPF_REG_FP to bpf_xreg_in_data_deps() miss rX -= r10?

Yes. It refused nothing that loaded before, but "rX -= r10" got no equation
where the same program with a copy of r10 did. v2 asks only for rX: the insn
overwrites it, so in front of the insn it is needed only for the result.
The new selftest is sub_fp.

> Should pkt_range_falls() check pkt_has_bytes_left() before calling
> pkt_bytes_left()?

The subtraction can wrap, so v2 returns early if one of the ranges is
negative. I found no program where that changes the result.
pkt_has_bytes_left() also tests the offset. With it, the range of a pointer
at a large offset would get smaller trip by trip again.
