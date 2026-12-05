Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458879;
	b=mBmnup0sKWPWC8pgXOFkRCxxmqXKn9I5WIh3a7fmOfXuO/ZRCUzjmnx43Gd7ChMZM2KM
	 Mr+efmJLMki1rfKsZ8Q6YJLh7gpRctEYMBsUoN4XuQwuAo8F4vlVfIIgRL0F9nPH4nAUI
	 fdmZL+lfKnfdmHxdQ5Z/9xrYfCSK0ZlVaem3qeYgGOkzxiDZ4M7NkWwmad+vDLvDCqh/W
	 3dQLgsdMZOiufwVIfaKwpBinfnhliZ9WQwo8f1PXOUKlcULP/eTJFXn5siB/inpeosipm
	 IuoLicasLleehCDCb3V7vq4oT3yy0/cYWbmbkvIx1Pv3R4XEHezMwVhl2pBopUwAPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=99RRDsdjfWNe2uDjkmI1VasmCEk2s3gNslfHgdxU7Tc=;
	b=fXCDLGtYbcwtOi26pw+cF2cX8Mzde9N8XPa3bj9LkVfhfQ55g2IAUgT7aojEhrrBQOFe
	 4OvoTn/zd+t6Hp7mRrf08R6lN9ETwDwO6QhX2fCbMhse8DUgmk7B2hfPUPDvQk6c7Nzv9
	 XKhSm5PViUFD3eY6Psp4Fje1IAmLhmfqdgvMnxAcXyrH5JkWEWxbIGZ1yioAyLcXarxP7
	 AoC93GSPHFV3bTqpXk1XsUkXgVFfsVxGGpujZ41cliO2UJhhcV2DGywxfsUj3x2sqiYTb
	 9RzRon5OrjTqi7UuPUGiSLa3UkswuGSglR49Yb8lNQtLJzByCVW+CR9oN/KKpBHquxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/h+efDT";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227CD606A334
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 08:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227CD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/h+efDT
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2af4c8d00so136339c88.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 05 Dec 2026 00:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458878; x=1797063678; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99RRDsdjfWNe2uDjkmI1VasmCEk2s3gNslfHgdxU7Tc=;
        b=q/h+efDTUbncg0Hx4eCEvMokO5UVZSg6P+vIc981WTLCbiF0lStU224yj0VqFUly8K
         S2LRzBC4mvBMIsUgVZeg8+BOw/0Z2wUyNK+DKiebHK6V+uzm9wdb95mLf3HEbf8QttSP
         5Zo8zhVuNV7EABmjCc2TrDsu1ObQ6SnxduqSZlq7yu5GZOJ0wz2LSJNnUU5TZueZWVKM
         nevnu0o27PzwlEB/5rOqNAowtURuoMJ42Imnd9bncz4v61rw5V2QbWtolVkIpYQYRstI
         byzV3Y08HVp61jAmCu/smGjRl6VtME+nWSS3dN9201JWfliUcxGgLt6q4iZpHKJX5fkt
         mBsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458878; x=1797063678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=99RRDsdjfWNe2uDjkmI1VasmCEk2s3gNslfHgdxU7Tc=;
        b=YIlRjiwrHfcyzH8RCDgKOwn3TDObckfpVjBaixJJrnFSoD/2eHL75C3Q8U8r2PjCAu
         Q+4gS6HHmDpmCdBSfi5FObq/qmhYUbWDTzV+sD5mEDwb4wN/QOq+y4HXiOJFu3Lu5hpj
         AshGJRa/SbWxysHysrgKZge6SnZmRykrRry/1h9zHBABH7qibTVnc4QKuHglO/Ky04v+
         XVv6IxNp1BZG8et7TBl1tnFGKXpaaWCddqOiukv4kW1rqfS78Z71qTGvwb/ZhJSvhv8i
         USlIESKMht7TTBdtkPahJR1Z21r4HKtvxPGPTkxXlWxynXohJM6NoK22tFjsvkPwjfct
         Vtwg==
X-Gm-Message-State: APuU4Z+GvsS2qup4a7dps8iX9ULpeCUIeKam2xKZ2Cs1KrV0VSrhyEyz
	mEz9OM/77YW0H6OZTHyA5sHVkpTs/c0Q4lE5EcT3940Bdw9rFrakYDMfaS/H/GZt
X-Gm-Gg: AZFdTZdX3uN/RGiyaPaHnR+/nTkm2HgdQXzKg4SyN/AQjk69n0WU0Nv5IQCc2EXYunv
	wU8zt/rviQhjZX0oQMLq6QDNWKuSDNrTj90c/sSDhh/fP5J3lJpqJZt5fIAQ6DFke1Jk9e/JMPx
	BdWJBg/KTL1qN5vi/QFjM5i5d1RyGc25Em466tgMwMrP96j+ajFOrMOVDsBHKVqyB+llSKi4G5D
	0eKOhWz834In7u+AxM4Bsi9N5TYzyF1PEl/yjAndsmCIMnp4wkFup9ZuDakX5E7FFeOMAJT2kYk
	lGYkIRRN177UIIuW33H7TBLxHz/ZYCsnKKplORZ3iamTXArRS+bqcY/57/zaAWwvb6eTvOL2T+g
	3kzmw2xpK8vBtF3cxYmh3br1vCNT2yzkNw+iz4w9eHaE8oEPS7v7Ja5hzj3kgUICpqZPFTtLteJ
	OFtzTWMlS0wb6fBPDu3VHg6SRYRuSqOMy1uhSp6MHSP7AOV+e0kbSHXkV1CUGdwRjBqWYdTCIYA
	s4I7MMI6VDYl6a/tcBH0tXWlHROgfOXuAIJp+PKRhqWBxcHCeP8pBZ5Ps5ueX7wRqMtBZOu6WLR
	igkR2bHPL8vFqogWKLJe06Dxe8/VLK4iVX41bejTBIUTwEl86YCU79KQqpnUcVaj21Pj9jn/gg/
	uYZEIbfGx4cbP
X-Received: by 2002:a05:701a:844f:10b0:1a6:7a2:cfc3 with SMTP id a92af1059eb24-1b5d70e3415mr4771034c88.13.1796458878238;
        Sat, 05 Dec 2026 00:21:18 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm14439454c88.14.2026.12.05.00.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:21:17 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: bcm - Reject requests with too many fragments
Date: Sat,  5 Dec 2026 00:21:16 -0800
Message-Id: <20261205082116.2597262-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251182@kernel.org>
References: <20261205064109.2526623-1-praneethb2002@gmail.com> <sashiko-outbox-251182@kernel.org>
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

On Sat, 05 Dec 2026 07:02:46 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Critical]
> Can rx_frag_num still wrap to 0 inside spu_aead_rx_sg_create()?
>
> This check lets rx_frag_num == U8_MAX (255) through, but
> spu_aead_rx_sg_create() takes rx_frag_num as a u8 and increments it again
> when data_padlen is non-zero:

Right, thanks. The check in handle_aead_req() does not count the pad
entry, so the count can still wrap. Please do not apply this version.
v2 makes spu_aead_rx_sg_create() fail with -EINVAL when the pad entry
would not fit, before it allocates. The other sg create helpers do not
add entries on their own.
