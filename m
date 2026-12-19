Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711428;
	b=yFTwtKs3dZfs8P00A1OPXAI/HIdXtL0LfiRjw7vHJmLEkpxlhpjFYqYqGPvPUg3bWqH3
	 XANVanBX7eO2xTZkBXMeTH0pRQgQH1RlnSQovzDExEvm4zbXjuQ8gAmHBybwBA2uQvIaU
	 hCJ4Q0FJkN2bXDLBhpRZpCpsR/+GZ9t8kpxmOaP0VQ8LYvBiRBZWUMlEFV+51YBA4jUov
	 rRJMHjEAMCSviqJ6RBIe3nT7Hi+1f89AZyZ9xj8ZwKsr1PQVuDhDJjnFOQJVk8ndFNemg
	 HCS4qxem87vuBcqPpsGDLXpef7Xd2FANA3ZpBzP2/qGbdRcGW0K8eONhjQDLy6JXbJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
	b=Szxzgoxu57q1uJAnUgwhN7Klrrqo0/F50Izr88IAsSMGEhUidZt/F/tyLEFzDenf4dEu
	 Z/B1xbaPydDOmw4ueB7IMEM2XM/xOmD5YkGAbwA9tm3C0okDot/qeWaXZTdEM9MgQheaI
	 hq/zqYTRkJHTz+Ar8Z4Jd7tbCmMuhaArNlEc+Lg97NscclcQLtle7Pkse57yU6r7Ma80X
	 mGkCivHLKm5upRw3d2/D8BYTG0miTaLp7ZXu/ar+Jt3ga18iU2wZgxqNwSroB5/ITniIj
	 K5vKZzMO/K6AUkA0DD7Ri2Mo+LtbVIXLWdQYEg2B3gE4SQi/s/08e3TVa0qf1tT4ASg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rS3hi+E1;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A619A606A6B0
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 20:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A619A606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rS3hi+E1
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c56c646b924so221301566b.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 12:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711426; x=1798316226; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
        b=rS3hi+E1Zn4Rv1NgO3yu3STlA3+xNyoUASLy7X0W4f7olY9hBVNgV3rhNmGAzhPl5w
         95+oL0ivqBYCdxfw9ONBsL/pFV5d9A312VyYbU47AnF76L+xrzPxk0GdlmuBuhn0lbxr
         JISuc7TqBNR68W2HXvvVxOv7dwepBmhoQBTlq5ksZ2zAQeB1O+yIbV5+CwKSqJ7TdTwU
         NzBY4HMdcK+vmldGQYRySGK0bD83xcQQj+H/hY2zKS4f4K/hOnyrgLMUvigknar0EP1Y
         oTAx9i2fzc5wwjObw3uUUTB2DhyApsS0Y8r+NOK3jRG6mHN9deie7iIqEPzN/7Jlw857
         Zm4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711426; x=1798316226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
        b=GVSKQCKC9EKKGj0bZpN7BhwGB0XwLTNsmD2hqDkWhdK6SLU8h1K9cQAdvBNNJ7jjgD
         ibEo3DgBjxCkz5X745EBwRHr3Yv6qnir9lTzmgeOExdjHzzz0WgTdkIFxZcD0yKG1Sqj
         Ghfsdb7uvYYTwLGqczqrgP/voEzQjkB6Ph5Gn9UtLAkNb3VpCF7wCndIp7cZxFqx75RM
         b+dk6wTYOX3DzkBGZ8SIzFGSEq97Jdexg1GWC5fuAPDku0r96WSCyN5PypWynk00dtSk
         YahAL7Yi9xdUfB+I0XJLPXFigEGBXdV4b7QGXe2lClUb4pYFvPCct5D7qPqyVjmmitys
         7AIA==
X-Forwarded-Encrypted: i=1; AL+hErH+/gvweCLzXuSn+qnOOp6SLxtY4aKefL2sum3TURHpBDycaI1JXLz5opDKuhTWaBagm4kIIDGEYrZ97BeZuyQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uETbzspvHR16HjffOSdlmbmfEBW4VsTyAkYO0QsxJrmUrhN8XW6
	mZBH4Hu5UWb2mG6GzFAErv6wSe0WPLpiSVXXtZiuC6pZdF01MiwNTmBcUNQWTg934g==
X-Gm-Gg: AZFdTZeEgOM9/sByH0lUHBhVCd5WxDyBAmVO6P5OdfUmAXAi2rrzh+GeiVRBWcuiROk
	v67zzigwalSIFWWkzKJmSWCnWbS846K78xgXK59kmZ3UvqenYZLjU/Nl3qoXklWFbTSVbxVyJSb
	TVAcJVWwmz2tX2p/9FKw/snPzQE6B70u0y0/aWCgssQ/2/+P1/UOZBNVgyZ1DXY/8tLi7Iq1u3j
	C+L3iDR80HyXj0gOeVVCaWRuqoeLyrFSmyfmgdbtyN0CWLib5XNJuTebCHopNkgofQve1gbHU1t
	jltdk/1vF4UOt5pMX7ysrXTIo0BEjxspesw4Qb+lmJblMhE0tm1xxjz0b8r8h38j/kCb+mPaget
	yhybn2Fv7s9PVLBmdOxRCWmvWiK8JG2FRNSarQk95gxdqY9axlv0IfIlMM5DT+JswcNEhWZZQW7
	UB/fhl7iREjCtkZfwdwbrLLJWRBYOMYUgF7jmArItV0X4VlRvZnYwHgCSDAUFUs9VaTL8USpKlv
	HIK/8adfm39wJOGuMwCb9g5Eb1/g+3GMdG939PTDp+C/j9AiLy8+4UZOcETstc3aJKOGPUCEZ/E
	9xPUNmXwhFeI39j9QCodHdbHH96Rae5Nh39WtTQRV8hPF4x9g6RZlnk4CPPcAudzv1zouP4SOVb
	pZidVdzflCZt1VGP0wM8x4HaWGo9Ex/To5rH+1qKdEuGxgchhkexG7O58riSYs3s6Pzfpvdopcc
	2zL5UF7dktlj0HYrrpgpwEDkJ2XcECM+43HNd6DP244ObrGurT/eA1Ozr6STUIPnzmwlkqi9gmb
	8iwIhbHW5ogBS1s/m34YKQOhK6vM0wemF9wlAFD9Bj8TBMGHabwHixZqPd78cQ/HiUUQbugbIz2
	RWI2uy8Uc84J4T5er8T1r8BwIh135wIu6yE=
X-Received: by 2002:a17:907:9688:b0:c40:5ee3:8698 with SMTP id a640c23a62f3a-c599c6df0damr125407766b.31.1797711425068;
        Sat, 19 Dec 2026 12:17:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm58060866b.54.2026.12.19.12.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:17:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 2/3] hv_netvsc: keep the RSS key across an attach with one channel
Date: Sat, 19 Dec 2026 21:17:00 +0100
Message-ID: <20261219201701.1672758-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219201701.1672758-1-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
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

Since commit 17d912568984 ("hv_netvsc: Fix hash key value reset after
other ops"), netvsc_attach() programs the RSS key that
netvsc_devinfo_get() copied from the old rndis_device. Every attach
allocates a new rndis_device with a zeroed key, and the key is written
only when RSS is set up, which an attach with one channel never does.

So after "ethtool -L eth0 combined 1", "ethtool -L eth0 combined 4"
gives the host an all-zero Toeplitz key: every flow hashes to the same
value, and all receive traffic lands on one queue.

Start every rndis_device with the key of the device info it is created
from, and give the device info made at probe netvsc_hash_key.

Fixes: 17d912568984 ("hv_netvsc: Fix hash key value reset after other ops")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: new patch (Sashiko on v2 2/2)

 drivers/net/hyperv/hyperv_net.h   | 1 +
 drivers/net/hyperv/netvsc_drv.c   | 2 ++
 drivers/net/hyperv/rndis_filter.c | 4 +++-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index c6033c4a8fb64..9edff5e054dbe 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -170,6 +170,7 @@ struct hv_netvsc_packet {
 };
 
 #define NETVSC_HASH_KEYLEN 40
+extern const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN];
 
 struct netvsc_device_info {
 	unsigned char mac_adr[ETH_ALEN];
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 2a218ef856710..ab9f13d7b6211 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -960,6 +960,8 @@ struct netvsc_device_info *netvsc_devinfo_get(struct netvsc_device *nvdev)
 		dev_info->send_section_size = NETVSC_SEND_SECTION_SIZE;
 		dev_info->recv_sections = NETVSC_DEFAULT_RX;
 		dev_info->recv_section_size = NETVSC_RECV_SECTION_SIZE;
+
+		memcpy(dev_info->rss_key, netvsc_hash_key, NETVSC_HASH_KEYLEN);
 	}
 
 	return dev_info;
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index dc0ec780b068c..bb0fde6487f85 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -52,7 +52,7 @@ struct rndis_request {
 	u8 request_ext[RNDIS_EXT_LEN];
 };
 
-static const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN] = {
+const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN] = {
 	0x6d, 0x5a, 0x56, 0xda, 0x25, 0x5b, 0x0e, 0xc2,
 	0x41, 0x67, 0x25, 0x3d, 0x43, 0xa3, 0x8f, 0xb0,
 	0xd0, 0xca, 0x2b, 0xcb, 0xae, 0x7b, 0x30, 0xb4,
@@ -1492,6 +1492,8 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	if (!rndis_device)
 		return ERR_PTR(-ENODEV);
 
+	memcpy(rndis_device->rss_key, device_info->rss_key, NETVSC_HASH_KEYLEN);
+
 	/* Let the inner driver handle this first to create the netvsc channel
 	 * NOTE! Once the channel is created, we may get a receive callback
 	 * (RndisFilterOnReceive()) before this call is completed
-- 
2.53.0

