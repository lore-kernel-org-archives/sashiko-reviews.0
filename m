Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896867;
	b=KVjdtt3J5MCCam66hqsFfGoU+IHEcoYJXgl0Qg6GznttfMK38umBtOFUQOdolzrf4bP0
	 ycBiinM0mfqrmsL2HhJYBFB0iimyCOpwLNQJemM5QpzQ55FQI4AN28uohISKHNdrnw6MX
	 y23WIcmWOsqUVbD8ayHI6W3iEyYKT6uVcedzNjDG27ip4+K9+bwQgsggw9qIsdlE5vBXb
	 B7sEUZr7zUtczys+EwKcb+lu9yjPD4FBBP38F+g1TZMJ+77b1c1wDudun1p9immmSgFyM
	 EI0jKfImFmqkF7lLQO5gl9K2wFfZJJV70/XZMUoFGGzeUyrJ4Lp5RNcZZnjThKnCw3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zil6RhrcOa7StLUZxBzdmU6VApuzRBcbCSamuTj3PVo=;
	b=0OACmvC9+X3UrjOo+n02tp5juuqCjd2N+RIep3qEYJmVKdwdafwLQSuhzxKlvDYLDNV7
	 C18aDgMtDJKjKmVFLuFFj0JhUK28CoKgGL4oc2j7z0o/5vPYJgr3cOzC9HjJ4yZ9cizj4
	 149zuCB8X0z72v71Y/pLRBCiykiapaQRfKdMsF4vZcBQQX5uI0X+8BM/OvS528MbJVF8k
	 Wp+idKNe/nM8w6GUYONyFJzBldwSqJ8358C2/+Zd6k5bD31DhjpEyGdYuExjR4HeQcz87
	 HbapAH1nRydBze0BGWO/Ufaic1e1nzpoV4HgxJHZwcJMNwlPRRavgBvlrtb8j2eZPjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGgXtHnI;
	arc=none smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C39606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 13:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGgXtHnI
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-47bd4bcc3e2so4219685fac.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 02 Jan 2027 05:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896866; x=1799501666; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zil6RhrcOa7StLUZxBzdmU6VApuzRBcbCSamuTj3PVo=;
        b=WGgXtHnIWKj11C642SJSBKtWklLIaq4lQd1hTpnbvmcnN7RmlofsLO9IKpi3Hemekp
         JBgwS83p0t91FRS350Bk1KS2VfOdbL2X2UIl0AePNXAJwci2JshKI/f0hlswB1VzPEOx
         F/VwYDlHnspEdyun4axyAy/TBvNh0GYpmIbmtQCO0tjzqeZswNI6IOavO9hMMAybzYiN
         surKu6nlSHVUGUk76ZZKk5ysbWQziJVhipVDiTQxMNV9b9uRHplXF0+MtFsvPSTM/tmv
         VUNOUhnIYdc6PQfJi6qlOdOoEdfGufATEIoorymn5AMtlLGFT/gE3Dpl9zg91Cpq3S0Y
         WarA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896866; x=1799501666;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zil6RhrcOa7StLUZxBzdmU6VApuzRBcbCSamuTj3PVo=;
        b=c4s3WIKHglQlNHHkXDmCVMTrZi5GQ66c8SJAJrAEzxcJdnhfsovZXK5Vf51cIDiIQK
         9Umcp+uA66dyXD+8ckss1MZ6Pqg56S7cVxPJ5sZGoQOhrnTOR21Z6Bz0e9USpi43L8Kq
         yBBjQtBWDqGhh/JYgcn5bnHnuTpV07D20tBbtYL2byB1RChHDVHrfcKV/IBRaPqXQd1P
         bkP4TnXNjpRmhGc26qArtM3Kve2rLny7GdXxHf1m3+vKJ3dYity1OdLUiEgOf5cjj35T
         0r2vGErT6+hKjMLl4ZYny6nHlY21hYj+QjJfQwkQoiI4gmi8RH35b+zCAJA2wrhipDxZ
         /FOA==
X-Gm-Message-State: AB4q+uHYocb+0YoV3pAX46DA8iZliAYMzCCNSnDtbwMQYzpsbF23YaTx
	ntB1He8qtBnbZ+KRkDxkkRMcT5sDwBzKfiki/ggFX0zhsQg74i2vpuDVdDtaYH3CLwk=
X-Gm-Gg: AZFdTZfVhJE8tJtZ9qUNu3IvsHv5LOHTnvr7FZvOn3rW3MlXuzu3Xb1aY2qXdM2OFNs
	6946QNujTL07bP4obvuJxyd69ii68O6qlApqInJrgRWRu1UatenyWFl0hofQdQn9wzwKvqisFfw
	tawjB8cGMtu135cpJfZqw0hikwyvIqDCm4JZZrvA4UKpZlj1ymlBQOpk9/1QAKJa9FzTN53xPDN
	a3dtpY08z77pm3CmjHSolwmgGfGuFt820YtE724WfwKfSd7ICbZ7y5HnR6Yd/x0aiNwxTL2NgNn
	+ZbTG6NVMdoZ3Wc94nJEpBu5g3+g2Juuvbg2kJ4dfbTUJcAGFGmizNlR1o+b3f+yB2hWvE+SkLl
	aawZtvN/ZmEtUU4XL0ydViqbYX8vY8OHGMZfRsC7meaoZoRD7yYXXm6RYtsGX5M3CleZh8wRT7f
	qQB1dXyJkMS5hYa+Nk+uOKdmbbPVhXiNQ9BGW3XqtEDswJUVAaEDxXzcOMgSEj2oRWkhNiNiA07
	5ge22C3xAdaAduVT6w9oaJLEkFt+QpMg1AWlY8cKUv+ecACN3rOre193RdOJ/ebpJYMmGdSztBH
	3V7nNz8pgkj9B1YtogCs9W2PV6vNsXQRrZLRr19/DOyWRKmEBAR9HcK8qp2g498hqpEV843DD+u
	5fFRsnmiTrzQSxjh5jpeE07GO0oNh/Hlpx08HuaZhu96MLOODhstxuog43g==
X-Received: by 2002:a05:6870:1747:b0:517:4c69:6ff with SMTP id 586e51a60fabf-51a75c630bemr30132270fac.9.1798896865922;
        Sat, 02 Jan 2027 05:34:25 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51b830ac7casm27321296fac.0.2027.01.02.05.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:34:24 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 03/10] bpf, docs: Document the overwrite mode of BPF ring buffer
Date: Sat,  2 Jan 2027 14:34:23 +0100
Message-ID: <20270102133422.801732-23-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-293047@kernel.org>
References: <cover.1798645332.git.memxor@gmail.com> <d5f3e12ea52240e90b4cdce56262419c6851a6ae.1798645332.git.memxor@gmail.com> <sashiko-outbox-293047@kernel.org>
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

On Wed Dec 30, 2026 at 5:12 PM CET, sashiko-bot wrote:
> [...]
> Should this clarify that these counters use the kernel's unsigned long
> width rather than userspace's?

The page is laid out by the kernel, so these are the kernel's unsigned long,
same as the consumer and producer positions of a regular ring buffer.

I'd rather not go into compat layouts in this document. libbpf's record API
doesn't support 32-bit builds for this reason, it fails with EOPNOTSUPP there.

> [...]
> Does this protocol break on 32-bit kernels if the producer laps the
> consumer by 4 GiB?

It can, yes. With 32-bit positions a consumer that falls 4 GiB behind can't
always tell that it was lapped. That's a limit of overwrite mode.

> [...]
