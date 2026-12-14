Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272787;
	b=1MwmRnCOSzgwkZPSKfZHJmB//pLx5Z3aHAvubp/M+WdgdlI/pnp4DcuX898HzPMetKU2
	 hqhzwrHy/Fn8qWPFxVGndgULJ9DnzJZJ/qsMZfNTwlWBXt+VyxCXhlxx5YZ+4aY2IKRkS
	 i+iO0uHTW6vnhCPnV1o13HsYGbctDJ2VBmzuWNEI+kAYeVxWUMKPGs07ZVARzJq45lmZ0
	 Nfx+Iu/lj0lfHi5zcImqMbHZmbWHEc/exrANdQzo1Ggbx7MQoG+1rq9lpwp1wVtx+QnkF
	 548tHt8042yjmxGNcsMnvlIjleI1KdQnCZjhyjJx81u8tesE2+CEu0gegq/ZT058WPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=tbzqg6snDRBWvjYiwu+/VJCdcxRkSj4feP1mOYDTt4U=;
	b=irL2/1aiEiWfeckIP5ToA3W18tI01ETIaNQLCNtgRwQpatQH28reGap60Z3wmuFkmn0e
	 uxMdoO/MZHrQVZHGtGSht6a51gaHJuzvpXNZLDMILI8+qIEPpvzYsQTVHjAOq4G5uy4ZC
	 eeMyvYBqir0xYegqXkf9yvKpG2zgV3E/NopHStpJLdpJIJrU/2r2fb+brof60w3rdkhgq
	 fWDp/J4UTs87wfEvTlDuKOuAD5yf7zmEbj4M5hhpMLBkqRZYaUVZlXRCXN/nvCFkE+fpT
	 TYOtuwWzxY+SCaS9aAJtQwOCqVWtX7TpXhDr4ALiLjXE5673z834DpeOilyp/b0ZnYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C97Shjjw;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83643606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83643606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C97Shjjw
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so18583515ad.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272787; x=1797877587; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tbzqg6snDRBWvjYiwu+/VJCdcxRkSj4feP1mOYDTt4U=;
        b=C97ShjjwR5PEYIvPZa88YHjY1+cK/8yO1MfC5SqvipoYjNuB/+PC5G+RNr0xJyLQ7B
         ji4e24CVN4/CpUH//dC5DNrha+yD+wXqu7ph4ggjgGZS3bLHAXNpgnItMcuwynnXIA/C
         5nsqMmIffJXbj5EpZ223nDdepkjptAeIWUepEDW2Ab3kXg2Dq7SYjqtxQE141EVlqPTz
         fw8Z3abFbit+LzJ/wVkR1/6DEsr7VB25HEJoVH57qSsVUhLC52OLi8PefQVs/FEnG3RF
         8r7ZtO0p+Rt9SeDXBFGxOKmeVGLQ8O7nLrtpAdvljCzg2GY4NzoV7T9q9OZMjXy5B8/S
         9ziw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272787; x=1797877587;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tbzqg6snDRBWvjYiwu+/VJCdcxRkSj4feP1mOYDTt4U=;
        b=oe/Y+wxXFTm/29RzbKlLfeN8oi4osoA0zhGHF+dKqoa3suPRxEJwe1YjzFcp9HVA/q
         3IsbYRmxjK7KDT0mxiuH5xF1fPFRojNHaxv/gyphhzudT1w2r4zCsY1eDNaWrhDUFUh0
         DnnfmJ7yXRXCNgCfZOGPyZRvLtl0GStl/m3LPkzEkJEHInvDqDvG5UwYZrZFiiX9YonI
         nuMZXxDVDqilYVff24IRQO5RPS549MHCFoPmS9pgjQXqc0Pj2Cc5bdP/auu1MnEeV9Xd
         BWDDqaxxPw/wytGvcJ5Z2nGq8f/QcOv0NiOKy7+Pm0YacRyYb7zAVg6fmZYsOrJCLDbI
         Xpdg==
X-Forwarded-Encrypted: i=1; AL+hErFxn9oOKz2Ede0GO+k7W+yQKSDVELgasSZ2D7dLTyw1PM3QBcmhaQ17DF7Otl2Ca7jmNp8Rl/qcTgYqXj7KPQc=@lists.linux.dev
X-Gm-Message-State: APuU4Z+7UhqkxL8ecEMiUAqP8RUruGzRvTBWKbG+1bH1ZbdMmKKvjPp8
	XvEl1DygV9VcsU2NpY14fnqNUBH0CgLfX9xxTLl/0auXuTZ/2LJRNPkn
X-Gm-Gg: AZFdTZeCOI3pLGwnXJGSLqN/lRZhSIfucfSWZNfriUZkKJazsVJ96pTqbW9/DVAg79x
	N3OoD3qAx2yROiaNBAHNY6bM7VBE+H7HQ3flmqqt2VqVvfrinxCWjIpgZQnkiCRwwOnpQ92srli
	tVhzHo+JE/nTbQp9SX6ZHI/u7N11ShQRNiFSKxPdHdArrIJZRX92u9pxgonY/uuGrShWex6+hTw
	cMFjXmuS2iXR+yi/ixHkYKmVQ10RtUaeee86W6MBdY/uw/kdgTTQZnxUnqOzmz6d65bPsY2S/5p
	rgfOMI/RONtIdG10Rwq0dVlRde3LaeQ365RWWaDAfE0LrpyxxfAtjevGPcjuVefjxZgy5wtOJSg
	62EBkKOQm69dwXHroarhnMokfvMD4fjXfRXC8jV8QIEF2d6TMnhjiVLxofG6qPU+mhPBW1AjSNo
	YamFFyiO1FQ6vYcZpI8nJyg+CtvI6xyHGkSgy7FkeGF9U01sR3eT1fgq477CKJ1GIDJQ6qto/TP
	DOAERUdE5eyIHF6ZUVIVQdhiCQbUM/OB+rY27AiIR96nCUQqAOl+8Dnl9H9SPqOU8Wi5wBairyl
	bl8882q15f1ppkyuZtrbWh6QxJBWqmE7iYpjRPcvdwr4b0HIO5bOpkN+76vsqolIihRRxOJTgXW
	UjGV4tIECAa0nbwn2xIJrN67SEGtob3QQG8vrh0XwqkNsesi2af5CfSJM5xn7lA==
X-Received: by 2002:a05:6a21:328c:b0:3de:5212:ef4f with SMTP id adf61e73a8af0-4234121d488mr6635317637.28.1797272786696;
        Mon, 14 Dec 2026 10:26:26 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:26:26 -0800 (PST)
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
Subject: Re: [PATCH v4 5/5] mm/damon/core: fix 32-bit overflow in
 probe_hits weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:08 +1100
Message-Id: <179727156819.85.4106539024755686556.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261214081643.3788770-6-liujinlong176@163.com>
References: <20261214081643.3788770-1-liujinlong176@163.com>
 <20261214081643.3788770-6-liujinlong176@163.com>
X-Mailer: b4 0.16.0

Hi liujinlong,

On Mon, 14 Dec 2026 16:16:43 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
