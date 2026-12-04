Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384190;
	b=rqafCeRp8qM5uMuecsHU0vaZrM8nSFJkFpuAiXINmvemabtVQVOwsx1fY6IRJfVFmASF
	 n23ux2fjtJSYIrxWGj6ZrAQRDzp3poTHkwApNlTK0Cdiik2VgaNDwBWi4JA1NxeDYcEY6
	 FAIAl2F9+ejGTHxFsWBXMB6wBZlT6DPtdcYGbynsFxO76Qd3SC6J/LkWUh2hIovVclI4W
	 IuLG+2cZqV+BLp1xubbEjIEQExqs3Eq8kcHJTxRjX7oig9R55eLcoCls4EMKmy2osLFds
	 i7S776YF/r5XSHoshjtHU/9trJVntBxL2FOBlD1wjQbLhfgmbuoC0pINbD9aZQzmMQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xkIu1PdliN+vv4AclyDoMhyjeNDKC9JR6qQT+op9LaY=;
	b=m893BqkzI5WQy5c9XZeZxEhRMebk1oCQe0kFtNbcL/1twEdZaxUFT4zzEfDbM80Z68XD
	 ovn4TKYy7jkvsLqXLBbBrh6V0NiLqYUJnW/ux74iVeno87bh6AHdaIsm+6Iy7hJLUj8z6
	 gqlYPFb9ynOBPdTSY2NTAQlBUSspWWslDCpF4qSED2Tpj2Cvdy0WfxkHZrH3QxaJUIe3U
	 V/eF3PBwUQ321fFG2q0Ie3cT46qPT8/FucVGuW6WlunrafOa6LWtpFNly04rOaonJnpHd
	 y5maywMnpb+ORbPpkryUISwQdrqbRimcEHsv6avjz2ft+tFhmh+Jv3hi4XimtZmp54Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BprM5GOI;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F29B606A322
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 11:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F29B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BprM5GOI
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e3b22e971so427541f8f.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 03:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796384188; x=1796988988; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkIu1PdliN+vv4AclyDoMhyjeNDKC9JR6qQT+op9LaY=;
        b=BprM5GOIIkkDouV09hLLn9COlFGAWu9pF1sdmtAMZgXZvCrWiy3HuFJvpQdM6CB1nD
         qeJHneMHugk0Z1NZ8fg35365Fphxn2PXkWnW3wnhz8EdJKT88fhL300xM4kPV/mJeGZO
         0KBcsAm4z8k24Q2Z3OFwdr4LffH5h7QNMW/WmV9wOw6u7MpLixQy1eAn9j8TT817YxrV
         XcHyUDp0PuBHPzqseDKhA58laSdPN1Krnl9ow3Y+jGaapGRRA/9qxVkA+B35M3+acbsO
         RFxHcELQIKdOlkm+SmRkI1fW0NMt2tf4zLSK6Fio9q+DG508XcAVaNQ2jmuKlkhfZTm7
         L4fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384188; x=1796988988;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkIu1PdliN+vv4AclyDoMhyjeNDKC9JR6qQT+op9LaY=;
        b=M96ymX5saDmgQqTOA0/9euON36XVA3bJj7uD+dXlgREUiuHfGq74CJlnTdDesej+rF
         yhuOBArIAC5LQ4v+PA90cN2QuW1kNNk8QTibfpmL/GvIyEfRzw54lsVh/B6WY9+XoZBI
         THqSFGpxgfZf82PPiEiev3L/E1O31s3dpnE1mB6WTMd6+9uSLL40/BGNFVFfwHPNnA8e
         yc4brF0fg6wsCJgUAGIt7b4JE9grLcWalW+1slabon90xgYoZwfFBDTd5Ldo57cSpsaW
         jrKbGpNmloQYK/9oErmLcqByiwX8BDjZFZeRUuisHju9AwZX+5GlhTHKCDjZ5HCDwU26
         yJuQ==
X-Gm-Message-State: APuU4Z8sElSSY0cvGIGVHFVxZ4ewYGJWBzC1uApvv3i3+T2V3J824yHG
	6tp91Uqi4801fEGJWHEp5yiEl9G+hjCBdHv4o3cocq3cw1z8uG08LKkx7PJ6kOGquhutZgVpOai
	L49DYCcs+vCa4
X-Gm-Gg: AZFdTZfP3UtHJ/9KUctdm9SJTyl9S6bcHCym/M7/zXBWkkpLwRt8wqMXYy/7WKjUcA0
	WkpaEbAbkjVP+ObvGAYhRdBUH48FRJ+R3yysi/cTXD1MM/Arz31wZynJFLOJVi28Is8s8lJgofl
	zaXQfi1Y+m4Hw8IezyaLGIXqPGi5864nZUh89/A6Ix6Khr6TLrV3qNHHSvUcYcDdaJB7pemKqtn
	8P6oL5Mnn4IlK+H3l34tMnHI9CkxCGe9SczL5HOT1IbCI8t7rFdY4KXPw3J5K+MhdhP6tMQe46s
	rBNZEcQcWizQiH7GmYdoLL1A7ExrCjhRFpMQnvSp8kl7lYIeayEKziVtA2TI1uDKbKFr0JBqoXI
	zf3tcv57gvnBy5anO2pBiR1eoasHNrySBInK95vTKQNKeW/HSI339GG2pigamE9W/z9yA4Tscos
	DPCad5oaNet9NvgYrM83zuwauvOjmGpcksiCvAWf8xcOfyqU2aoEGHU/CeL/96Q4m1ax+bGGZmL
	Ua2M7MBaLZ+MSH6Vf5TJdZ5sQvSZ2qUir2H9ejrEM6dvsHXediVvvioDgru8zcTB/at9czTEnaX
	/c54ixmx7onn/Q6aQg==
X-Received: by 2002:a05:6000:2310:b0:4a9:4dfa:c150 with SMTP id ffacd0b85a97d-4d1ea1d5f3amr3498312f8f.33.1796384188350;
        Fri, 04 Dec 2026 03:36:28 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0f6sm3827752f8f.31.2026.12.04.03.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:36:27 -0800 (PST)
Date: Fri, 4 Dec 2026 14:36:24 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joy Latten <latten@austin.ibm.com>,
	David Howells <dhowells@redhat.com>,
	Robbie Harwood <rharwood@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-crypto@vger.kernel.org, keyrings@vger.kernel.org
Subject: Re: [PATCH 4/4] crypto: asymmetric_keys - Print the correct offset
 in a debug message
Message-ID: <axKluHb6KbEVHZre@stanley.mountain>
References: <20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu>
 <20261204-crypto_trivial-v1-4-9e0865f6d9ff@pereq.eu>
 <sashiko-outbox-249439@kernel.org>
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
In-Reply-To: <sashiko-outbox-249439@kernel.org>

On Fri, Dec 04, 2026 at 08:52:20AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] crypto: off-by-hdrlen debug offset in pkcs7_extract_cert()
> --
> 
> commit f0faf0419a12880593a89a85374f99bb1edc3463
> Author: Dan Carpenter <dan@pereq.eu>
> 
> crypto: asymmetric_keys - Print the correct offset in a debug message
> 
> This commit updates a pr_debug() call in pkcs7_extract_cert() to compute
> the logged offset from value instead of ctx.
> 
> > diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
> > index 7f00e45a33cf6..c5dd638a50fe4 100644
> > --- a/crypto/asymmetric_keys/pkcs7_parser.c
> > +++ b/crypto/asymmetric_keys/pkcs7_parser.c
> > @@ -445,7 +445,7 @@ int pkcs7_extract_cert(void *context, size_t hdrlen,
> >  
> >  	if (tag != ((ASN1_UNIV << 6) | ASN1_CONS_BIT | ASN1_SEQ)) {
> >  		pr_debug("Cert began with tag %02x at %lu\n",
> > -			 tag, (unsigned long)ctx - ctx->data);
> > +			 tag, (unsigned long)value - ctx->data);
> >  		return -EBADMSG;
> >  	}
> 
> [Severity: Low]
> Should this subtract hdrlen from value when computing the offset?
> 
> asn1_ber_decoder() advances past the tag and length header before invoking
> the action, so value points to the payload rather than the tag byte, as
> shown right below where value is adjusted by hdrlen for x509_cert_parse().
> The debug message therefore logs an offset hdrlen bytes past the tag.
> 

Sashiko is correct.  It should be
"(unsigned long)value - hdrlen - ctx->data".  I copy and pasted bad code.
I'll fix the other code too:

Old: PKCS7: Unknown OID: [39] 1.2.3.4
     PKCS7: Cert began with tag 04 at 311626400

New: PKCS7: Unknown OID: [37] 1.2.3.4
     PKCS7: Cert began with tag 04 at 57

regards,
dan carpenter
