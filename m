Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272800;
	b=SeuHzBXur7kXAv3yPCU2u8iF3LN/CQ6hcnc7Bp0SvZ7gdAOhbM46qtZwry0dmH4b/ZoN
	 cucKqmtqvN1R37pYV8l7tT8WeYLG9e7IutzqrmUXuLI6V4REDy7qneljTTLlKW7eAYRKk
	 LlAUNlH5jkKaMW8uIHt5WEGZgxqwKWyIdRf4prkizMF1k91gQPsHC8U8YREexfuGZq4xi
	 /72Y8WibQzeMz7Jr02v/hurGfXmFFaOrzc8DwndgUTm/oVdumZPU34yeHA6mQCqn1m6ry
	 CkIa5RthA3YmfHLpPn6gb+7vHKJU6abOmrykBNAy9EpH7zKygszYDrrI9PO/eQAnYFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
	b=l/OVd4HVe+SOaZz8wA6YiIWRdyVifRaNRNgOvPPCalZA972wkIq+N8+W0aRF5by4oDjl
	 IukW9tzFWdQ8zz1ksuDV1gmUkoctPn+4vMMbVfMoE1k/e2pK/wcQcZoWkFQtfngb040e0
	 PzST8w8Jhvpf+O0b8KEH6rUvTzVR534ANwgxYBkbwNmNL9vsrvyWnn80VUh5sozGkkMCb
	 Nu93qT9T0/+ov0QoVr57poynchfUNST6NksIvJgMe5vlSF9P2+n+MKgwTPLK3xvNjas1Y
	 iIxtAjT/o99Zt19Peoel90ZAonel9x3KYCWC5lIgs+1M2oFbsKp8gVUF9Unor1c5RCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCo9BqVG;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F7F606A321
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F7F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCo9BqVG
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b17ce7a2so547244a12.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272799; x=1797877599; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
        b=cCo9BqVG3CvOYAm+hg3ix1PVk8SaS01GyUnNU3NBTT+OuWOrL53zlk7b5n9ZKZyzJo
         n5VBhZ6NBlaygSu84H4KJ22ddAKSMjnVPHI/J96hAM3pig7OD7FhQeDT2C5R9n6Sqaxn
         9EFxEngh63ADdyrXpXBHmmfnumX3nxF1ZKNFbdJIGjJlFg5aQ17+XPmTdmhwJ/WvoGRh
         XLaIwyYlWSFBoj2ZQ/o2ISE9vmt566NeiSb5NPfFHvNU8ppdgQjki0y9kQrpONls9oyE
         PjMpkTBcFG8rRYopstGLTjeDHYTrhN0r5dJwDQYxDsjyyu49a0wxozPXnj9mtzF1xXk3
         6j5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272799; x=1797877599;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZwI8y/CnBt3BfOw3yIXxCV6vFf/EX2t8OyVcWB+qZs=;
        b=MBbtwtvZgs3GnCZJ/BLd6ZNGV36Kct7jdc/xogv9nc11Ehv72UPac2fs139hvSK/jV
         9smyoritusNWagR6DYJQiXzWHcb3Oco2EpaikwtU0Kg7NqcoavBTiqSvYVAtpIkGTDq7
         F7uw3d8/HIVSkQecH8LCwjgLeYmy4I6bzEevp9YLb6zH3/tQpsIf7BVSXkxxBm2oyuLE
         Wwt4AVVj7TO3x2JQTF8Ek/dSmojiUHDwxW7hGakyIfTsFmbLhd3yVJlL8cNR+5Kv3p6/
         0bj7oKrRORBuReOjFYQmI7Sa5QwRvMZMYRwmADaf+RdT0Fu9A8qyA0K0yrWqdTxpU4Pe
         uJVg==
X-Forwarded-Encrypted: i=1; AL+hErFYwwvi1gxb/1D5OyELX4ugUCFGs1yjiTveWjQZlbQDBcfaXW6WfLVYAOhjkOsMWLT0hvxwdsWQMFc0edtZkWE=@lists.linux.dev
X-Gm-Message-State: APuU4Z/w6SPYpUZmvJuJGsojU+ojSFDWMgOxVXkeXzy4W4GLj7RWFWpp
	fWP4tSZuWcbuh99GM9aM0+haV8OgTSXijE8ba9gkz1tRUo5Vc+573iWm
X-Gm-Gg: AZFdTZfONACD2EiC0oF9RUlZoN+eRW3eUxJ9FSOFmaX5XJFvsr58/4YBG7eqcIUHPo/
	L3YzkUwy5CrChiFQ3YZYKDdo4nweBsOW53Abhw5dfWEb02Q9XCjLJPk5Naj/wNYCOECuyx0m83k
	qHbnW/myN4y8xTqZ5G9dzGiYZxf6ur8F+lUOZt1lETbLTQOIURyul4W3JF2Dkw7ifZkztnw8us3
	C36edKSCzpyIS5kxMqTvXT8OR9adTFFb4QqWQWt9rN67rU6K16i2wHQFv291b3j2ZsQ5d/Joeyj
	j/9EpZV0uDZN0Bl33uAqeuAEDJ4vP+1vA1VCVWl98hDDDpTBn8vPVD4p9QmAlv7+EHXFqrQLBZh
	ThsdAiFdkkFDzKYXgugyc04gI/AKzJqcWkrYS+2Iz13aCmDXhU2bL+RQ38UIaMwhuxrNQhY4el/
	ZeQ02xTRkML3ySCIrlEqpoPTfjtPkg7Bkjf7gE3yy9MX6s5q5lJ6YmliHSpECNUS6/BpMMNR/g3
	roRIJELWORQEA01x53kZZLYMl2XQsWqHpyUw0KKT6HRACbN8OIe5T3jg70UHyeocXfd2YZcw0Hu
	yXk8GdR7b4STLRtqE9aZOo5fiHOn9lIt+g5LG/1zMTDqvcbkINS3s0KxchCdV6lgUwaSE4d0xdt
	FKVZQJIu/30vp4we6xmBW93VjxgmxVsl1tK93BiHc4gtiMiAYBfqJQqsrrwZlqlXymvWD+8Vy2W
	nogbXnHW4=
X-Received: by 2002:a05:6a20:c902:b0:423:fc03:6a35 with SMTP id adf61e73a8af0-423fc03723emr5006137637.85.1797272799015;
        Mon, 14 Dec 2026 10:26:39 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:38 -0800 (PST)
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
Subject: Re: [PATCH v2 1/2] selftests/damon/_damon_sysfs: support 32-bit
 systems for size range
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:08 +1100
Message-Id: <179727156848.89.11423796210870872997.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261214081531.501398-2-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
 <20261214081531.501398-2-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Mon, 14 Dec 2026 16:15:30 +0800 Enze Li wrote:

> Set the default to ULONG_MAX instead.  This keeps the old behavior on
> 64-bit systems and lets the tests run on 32-bit systems.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
