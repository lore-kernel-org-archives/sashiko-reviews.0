Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602686;
	b=pYkFy+jmg2M+lSEiS15vbt9xpHqTciKDg+BfSUovpYP1559OrFq7666931Hgqo9mecXI
	 V2TpIBXZ1dKF0VDaK3nOBF/lIrec56oHpXSPTpCkSR28rle8o1twTiRsr/ZfK++II7m4L
	 lLRmGOatnfro0bYBtCTTdX1+m5wPiMpHuzvuLQO9uR5P3ZwxxglGHIu5ZbFA39pQYZ1hE
	 kKPEhpW73hl3WgTyQOl2g8TzpWuDPk024Q4lBZj7dWT7CN5LZKUfMcvp8dprWMLhhkzT1
	 LjZLSHRGUyHGtkbLCCSlh4sw/WH9L7c2SHuFQ+mel7N2LpRKFiTk78DtJPvx7y0GUsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2VhW+zTR+pLaExcV7VZ5L6NjpOhxAKoENTHN4JPb/z4=;
	b=XcaDAZuQt/cfUPX7iU2Yru5xMw1jxnDrrL9fEFOr1V4pNAjmgtQIKkdUeqSAWOMwOR/S
	 4OA4GfEqSBLitvH+1K6OBqM4w6qdh+fD023rVV+GUELGMbs/VXkuPRjH2WsxKoM85AIoE
	 9qqirRYccOW3JIOcZVk1kKMUWtn3hnTDTBYJtZnmnkhF8YGJQB3BKRDniDPgJSslolYGq
	 uZvm2S+ZgDpPPlI+1VnZJQRQrNIiutLKgd3sBobUz9BTkHzLmcDRZyxaF5AWtpEqjLBre
	 J9GCiNbbwLoytxToE4IoYvJvnbU8NT9pb/ISzZP6K35lesMFx0UgeBngkZcm/LjCAtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xTwZSR/x";
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E48606A339
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 14:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E48606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTwZSR/x
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so5691867b3.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 06:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602685; x=1798207485; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VhW+zTR+pLaExcV7VZ5L6NjpOhxAKoENTHN4JPb/z4=;
        b=xTwZSR/xoG0ud1ejoLzeCcdS6PF7wF7XrGkZ88hf/dCOl2jAGnVVsFJQrE7glHmeU7
         hqL8dh9K9Wfp81Xa4foCwL8NEst9QWWYdPa+MGUJpJz3eKE42NAH+/2hurk64bb2MatS
         pDOP4g1IPsi7oSJuxkIZnvm7IYs8+sbsQghx4sEbmLoUvjgR39tJErUO4MjNOw+9zg7W
         MWq8+F9908TEboXaV4J9ujByaGrXLH5ewYQAtiXh/UAZ+XoEn+J+kydiNGS/T1peDAav
         RSl1Sb7xhnk7q7Wur+c6DO+VDJlAjvQ/jpZDGzKwLwJ+m+yPNbsvZYtRTphXu3IEuMvE
         izzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602685; x=1798207485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2VhW+zTR+pLaExcV7VZ5L6NjpOhxAKoENTHN4JPb/z4=;
        b=BMhO8ZNJ3ImEFE4FH1Lk3vFyXH6uQkAp8RHEds/b8NLflBhp8f+65XajbFeIeXazEq
         OpSjha9Tqp/zC9pL/UERDKxrLIuXzw/iKJXyO2kb72rH5b3B3yBMY4fWPlhg3r6mhot/
         KRXQfSnrvflGRvXjoqMBzKIlgKG/zmZeeGl2GGd9tziv95S3P8EtR+HS5mUqDssLRHAi
         H6oSF+1bjg/2iZucOUJQNHT643UhC1UcZgrI5xfVbafQwIYuYbpt4HBRvohjcOpkyPGf
         bIa22VtFb0NVPqqxYUXMhu8HN9t4URssbR4Y8SGnxGweYzpwZke1jgmvizy8yLuDjnG/
         6oTQ==
X-Gm-Message-State: AB4q+uGLChDFoi91R8wnUmWQImQMgvibyhET/PViCcktE1COHzDrM8ai
	jtBU0fgTFJuesMIat/tb8U4TVGbmQlTuTVQKJLh31B0wud6vhHdRAHSh0nCy3DxPKtQ=
X-Gm-Gg: AZFdTZcwidQWv3d/RAnms85rLbAU4BOLrxI/KMdtRywKzKLkQ7hrH2CEoIut0Tf1Uus
	xmk3YCXm9qgbTCNAMocvt2Y1UweMhfLDbBEFsE5fFC7DoUQE6MJ1iRHubXcJFOc/ImlbcBHoXyE
	bjMSbEso7AMPZtFH2II4Fu2zWs9a7gtncL1lf3DIkmw7TUQHxKycPkrv0o3e80Qn+CgVPYBn8Cl
	tBxszzrzgiqXtCGUhtMOgiztC/XjGGX5fezBSHiheGY7qZuvQQHsek50JPQ7G9aeR079+BwnThy
	RpbyToCZZ6j5SKE9WLUOdRdzXo+p7fdqjf1ItiMS81yE0aMys1yHizCiI/P9C8aGdkHiKYLp+ce
	sjrQpbFwe2RpF0igHBx4Yyy4fwIoOTNLLKR1b4EBO9VdA3HDHb5W/q5bJ8klkQ25OcVCCHJQG4R
	Mn7gvK42YoaFG7ujCwQ1BD/ydHiTdJ5WWy8TzfiZ6bU+iPu//LZQCm5g/PcZ1lNMrabsry5zTfF
	w+q9HWcsC8KNmOPrPa29FaAjYvNXqR1TEcBm1fompmT1viJwURGHMXJcyaEhlB6mdBtlpS+vCT9
	Io5Cy0U1PvLy4HgMz8tn0iPiC7m8ywNs2J73q/DVFttKCoTy9IaivAaKOEWFpBwWbzNaGqQNFcT
	VqHbr
X-Received: by 2002:a05:690c:a08b:b0:8b5:27f1:6889 with SMTP id 00721157ae682-8b7d89e929bmr19481777b3.30.1797602685508;
        Fri, 18 Dec 2026 06:04:45 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a843394asm54257787b3.13.2026.12.18.06.04.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:04:45 -0800 (PST)
Message-ID: <1f533a4b-aa21-4afc-a17d-73f92afae3bf@gmail.com>
Date: Fri, 18 Dec 2026 09:04:44 -0500
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next v3 3/4] handshake: pass the traffic secrets
 in the DONE command
To: sashiko-reviews@lists.linux.dev, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>,
 David Laight <david.laight.linux@gmail.com>, linux-nvme@lists.infradead.org,
 linux-crypto@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261217-keyupdate-handshake-rfc-v3-0-e45efc101fde@gmail.com>
 <20261217-keyupdate-handshake-rfc-v3-3-e45efc101fde@gmail.com>
 <sashiko-outbox-277785@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-277785@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 08:29, sashiko-bot@kernel.org wrote:
> Does passing tx-secret and rx-secret over generic netlink expose
> plaintext traffic secrets to nlmon tap listeners before
> handshake_nl_done_doit() can wipe them?

HANDSHAKE_CMD_DONE uses GENL_ADMIN_PERM, which needs CAP_NET_ADMIN in
the initial user namespace. An nlmon device sees only the netlink
traffic of its own network namespace. A user who owns a network
namespace through a user namespace does not see the DONE command of
a handshake agent that runs in another network namespace.

WireGuard passes its private key the same way (WGDEVICE_A_PRIVATE_KEY,
also wiped in place in wg_set_device_doit()), with the weaker
GENL_UNS_ADMIN_PERM. Keeping secrets away from nlmon taps would need a
change in af_netlink for all users, not in this series.

> Can handshake_wipe_attr() mutate a shared sk_buff data buffer while
> another context is reading it?

WireGuard wipes its key attributes in place in the same way. The wipe
reduces the time the secret stays in memory. It does not protect
against a privileged tap, see above.

> Can traffic secrets remain unwiped in freed slab memory if generic
> netlink rejects the message before handshake_nl_done_doit() runs?

True for messages that fail validation, and for duplicate attributes.
The sender is the privileged handshake agent, so these are its own
malformed messages. WireGuard has the same limits. I will not change
this in the series.
