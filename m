Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886553;
	b=H7iDzBXfyEoEqbDg114JwG+6uvt/+8qOLh7td0a5E082yyyLcg+nKOypCqu8BYCLMHIk
	 V0h0bleNYOmNjmsT8kBaGwrdjIPb5yLFNgzNciaE6XaetviPcWZy5rxJiAAEaYmqXdPqI
	 PXQGFmrbgAS74eCPFS3E2CpUS81ueyAO4FCWIEbb+1FZX7pHirKPU16z2M5QgpkZVbtVH
	 u8SrJYJTo94FpBjsaJ9tI1pxsG5NxQscFrPdNlI1MuTnJI2oj3AH4CfG8RBODSed8HKl0
	 KyyXP3cyPNY6+wrn8+oJAf1LTkPYXHgjQV+MhJR6QWHLgNKcUOiKDLv50WTs/JdRsZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886553;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jSvchpQ/hOMbh/+BlpqbtVD9sWDGRZAUW1i0VdSzShg=;
	b=TBaF5+pNfljnAlB3PNGnf1tc7c1AzJMHryslrgVnLlJRudAUzr0JJlKSUL9Y5wyqBy/d
	 4csG79EnHu5UM74utZQLWphW31iKIMubfobwjkzMteeR0n+In2Go6RLR+64M4b4swgvLr
	 2rr2wMtUMptP82JEtx/zRwGMlOiJe/L8uPuMVPvC0ebU1sm90of2HsYVbWcao9EjvXudB
	 /aSx8YAeR44cpuY4WdsqyvuqyYBGPvEz++qO3JnU+z3jFC2VXl2IzMkjk3mPATz4eNh5D
	 TNhhqZHFDfIRdXivsYsx25oPggFBOD+cY7xLhHxnzpk01JW/EZvZXxRw6OIuNl8uWNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bo48otTU;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B978606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 10:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B978606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bo48otTU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798886550; x=1799145750;
	bh=jSvchpQ/hOMbh/+BlpqbtVD9sWDGRZAUW1i0VdSzShg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=bo48otTUSFsxCt8oH3FTJu8J/UyuZEBWjvxmzCs106/kQCo++LpHlIoCM+BtEMlUU
	 TQN14tKImgGMwp25XvVYjhDxdr6tmR43JH/S1OKVUAqnkMy5MLVanHLa3RG24IQdHH
	 dtOpOUnojTr+bj2B/riY0NzIGYWKyuGhpHobnBhLtTxhtxFteuJxFy4A2hr/YoXgMA
	 ys50XWRWQTxS4saH0HqFaFFvSP97ZrcEbKouexmcXjyEXJQb8C2l9yVutThjiMi+y3
	 U+FB6KgCi7L4Aj3nyaq488ZY73l5SxMMvE0NhPFv9RuP2yvUzHvHJms5jZW6wMQ/D6
	 tpefsQ2I5aXEw==
Date: Sat, 02 Jan 2027 10:42:22 +0000
To: sashiko-bot@kernel.org
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, Gabriel Rondon <grondon@gmail.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] pkcs7: Add KUnit tests for pkcs7_get_digest()
Message-ID: <20270102104149.333099-1-rc4d5a@protonmail.com>
In-Reply-To: <sashiko-outbox-295286@kernel.org>
References: <20270101162336.93537-1-rc4d5a@protonmail.com> <20270102092508.57830-1-grondon@gmail.com> <sashiko-outbox-295286@kernel.org>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 85a21a5007eb56b3fbf9a04e62789d0c9dc1b47d
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Sashiko's description matches pkcs7_get_digest() without my patch: it
would return the 107-byte authenticatedAttributes blob in sig->m for
ML-DSA, with no check for a separate digest.

Gabriel's patch is explicit that it goes on top of mine [1]. With both
applied, pkcs7_get_digest() returns sinfo->msgdigest instead of sig->m
for ML-DSA with authenticatedAttrs, which is the 32-byte content digest,
not the 107-byte blob.

With both patches applied, pkcs7_get_digest_mldsa_authattrs() takes the
sinfo->msgdigest path, not sig->m.

[1] https://lore.kernel.org/r/20270101162336.93537-1-rc4d5a@protonmail.com

Ryan

