Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594555;
	b=pYdr4A2MQv5xZvQs735OsyNFCc8s1bewZG/2R8VV1C7UApfSGhn7uQXkBmsrnGKzqkm5
	 nRj91ufNAJL1Ci793OxZ7YzJ1lYJr+Op+czSF2wRyDxRi8FlmbhpGVK5AIC74fvf2L2bX
	 llYBwzy4JUAxeLkmZIxRUV++J8Ej28ukjihJElYtBudP4ZcQIMhJLA4hrSPWrWckLvLsT
	 T3C7FhokIXa96SgTRnBrVH67k82D7tFWU/Aef3SUZZ+C2YyTcEfg3x5vFRDZF0xC4qnnQ
	 8gq0MJmWzZB/JvVkTDQdxfvYQf9vXwD3cUHTmav3DPzYJGLNioa37KUFlqBdETqVGJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ED/rAaKVwPJEXm6eb/vDlWzfEbDm/7Ws0xspKtE2xRg=;
	b=xD1NtKsZ4oeDXB91XJ41cJV/7jRXVInKa+7epTHYdOC79GU9uyzr/e6S6wijY6VrsUNh
	 KimS/63Ko/NSd6HnN+ttPI8ByqoI166wZg7FfjexdFLmOdlOQYbFWr6yFWir4Dr2upQ1m
	 o4kJghAQ3uQr6AEM9Jtzkg0OXPQNCcONh6iL5bchngEr/LdzLoTHjbSvmTA861cesYCMb
	 9aqxjbRzFTiFTohDLaxTlvwm7Mft4kviUULckMUzQgA4fR25sfp9Wt29Bbcz/8r6hL+Rc
	 WX7p8idVPG7IMk1eRy8qB/jaBkft7t65hLmvqHY0KNn+Ylc4RyJf0tNI/3EVrmS2rbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XzyrVM6a;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDF9606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 11:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDF9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XzyrVM6a
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so361359f8f.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 03:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797594549; x=1798199349; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ED/rAaKVwPJEXm6eb/vDlWzfEbDm/7Ws0xspKtE2xRg=;
        b=XzyrVM6a3CYpdCDlqPaiNbTk6PW8zgvq3whISmhn+8ux4nhYCKKTV0/n7WJzY1zJD3
         SeTRxQTnNzENPy8IbTXgXEZHF8QHdDe1/dZpNY6i+f4QD8YdkHQQdv+u8MQk9Rm72D7c
         hspUqrX7wW1dKVC8G2u6g8s/D098uNtM4I3fHCwMNxhB4hWHoAFlAfz7fDluhTtR6nck
         QZAD5t5kW6rosMvGAVbO+d67xLhkVZAhQ+QBA8m6NcaXsenhWd9+2pNmctKW8k/Ah4z+
         NQOlZ1q+QYpFdoTQHHlI7jjrcHvqpmQECd7mKBvYbmnW82ybk6ApKD7zD0Ff+x3P94UB
         gCPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594549; x=1798199349;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ED/rAaKVwPJEXm6eb/vDlWzfEbDm/7Ws0xspKtE2xRg=;
        b=e2qMNm/JjP/taX0mOEw5IoTi21DeoqmraUM6NEKJgcdTxoEsWsW3glrPlnjHoT8C4N
         p4iOmjpkMNfktp5b/k1/vLHOIdkn8iAIiMXnKfMCqMACMiTC2doInjX3HIk6v4JMapHa
         jz4A9Np7QVRBidon//qqWYZE4nyhXQuT7N++xq/eOXWvICLNer/gC19IH9PWzIY6WAte
         SmL3HgfebiiJx9tI7Gt4iZkdsbEBs6/m/k/d3/06l0qdNC8MxJ//OaKjyAnNpH1mX+sJ
         syD6VJMhIgU7+dIJaFH1zjOccEAy1PGY2FQxDkj7wLN3RzKVBtJ5nqVrgD8HWD0nfAEX
         TBrw==
X-Gm-Message-State: AB4q+uEylwSCFctUIcMI8/yOlkPk+4ia9BYn2X/h1gBdD9d/pJnh0kfZ
	L5jO/ZJhyCnzUIQyAi1Q8Ac6C/oZfSVS4DXcN7ZElSnL6JJEMDBy+Nq5x6vaSHlMfyOjXfRLBv6
	F5KdxwCA=
X-Gm-Gg: AZFdTZcR58xfz1sAMW19Pq+3+dDSB1EHFr15FFefdXOEJRVYTkvWjDh9Lvpa4+ezLAW
	oN+K8Ej4jRBNanCkw8Ao3yxYk1qfFgnpwBy9soTF3xFk3eClIMPwO02VJpqvqFWMVGaaZCdfS1U
	qZwfO8XBwGfRGh+yyYazPFVxK9kl5onesJasliRCEx/4UvhaoPlz+Sw/U4N+XBgxzPQY/I+oc9q
	D+kxWOd/l9eN4K4rZNiMtAx652aCyz/r8Qx4fCBccJgRsQtbwGxuu1FdvjeSwUAIDlInYyStb2H
	TvlYuojpdQEIMhh36YRxOXP66m9GZA6uw7JqzurnrMdPJ8liiXfzu18764We7fijo8CGTi0Pudv
	e5RqdRB6bcyO23Ulw52TmqEB5IdqmhXexSevgDt3nUGK91FDPAURppjcjUGRon3qXya8hKzyLhd
	w++JIHfvxPI8RtGer7o6MqOSNsXLXu4Vx5J5xX3eLdE3+U9F7XWUCr+Zcz1HTTxRPWmHdm+VGGf
	HbhK6nsWiYLHwSs0lrKlpfVenlLiB8X0oTI6DByvZod01X1PlrKRKyY+yn+npscG/XdrwbIYQNe
	mldpm2V/Ogh2mOAkpu2r1rPf59P1rNb2BPkLO5CCIA==
X-Received: by 2002:a5d:6f1c:0:b0:4e1:7594:a89a with SMTP id ffacd0b85a97d-4eb81538202mr13623493f8f.2.1797594548601;
        Fri, 18 Dec 2026 03:49:08 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc78fd833sm7019069f8f.28.2026.12.18.03.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:49:08 -0800 (PST)
Date: Fri, 18 Dec 2026 14:49:04 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 1/5] KVM: arm64: vgic-its: Reset ->vgic_its_base on error
 path
Message-ID: <ayUdsCfAgaW64IKz@stanley.mountain>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
 <20261218-vgic-setup-v1-1-b4fac7ab895f@pereq.eu>
 <sashiko-outbox-277446@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-277446@kernel.org>

On Fri, Dec 18, 2026 at 11:31:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: vgic-its: premature vgic_its_base set/reset races
>   with readers
> --

Yep.  Fair.  I'll re-write this using Sashiko's proposed fix.

regards,
dan carpenter

