Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912663;
	b=49LwECLwvOkpJcHJo7REmtfAv+WRZzUlQWYwv+138OJfWcyIi1614okmEpXhWQYUNAP7
	 eynHe7kPfbFBrdmVHTgWzG+eToyzqhP7aRr6/TKfyE3AF6rTgRqfqmT5t+58Tgny7VMHE
	 zBR1in1bc/nHDWSj4V7sfu1e0ZuJWA3FX/dO9KZ8TDpIvlvdxdh/bj1450hNs+m5dLZ85
	 K7n3xUgjXrc259qgkB96pkz7zHvgMX/ysXQ1z5vHmtTLlRSnR93YVuxgu15e9TmONOrNn
	 Ldv1QojNsFouPlrTW7lOrwft4UwIw5IBzvgc02L4fvOONbvI1h+RpBipXn1oOnMJUhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912663;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
	b=mPvtvFQGyD7ccB3v/4RPGvVVDSeNkeZ69KUkAtAojer7aUjxnViesmlc8FpbT8GIFA3D
	 Lsr9g2JjN7qMfmXLFmmPFNxPMhJ3dzEfUPlUAHxnjYF5A/9eJkYwSIMcwtt+5YrwlP69w
	 rh2qA1SaQWgqYR+x21TAumH3f1GRcluXbVNgiPJKpzeM34DNA4277LK9sklcji6uiWo4Q
	 tVQhVJhcsXn3ZHHR0X0pz7xU7v6RFzxG0zAhEx1h36+nl9U9S1W+z/6bB/63dr0GukWZT
	 ivgoseaCC4ZnRpfEjoci6YXFO9tCHe/zJ18bfb3hDYtQ9uhgqASTZdqpc531x20W6Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JQMe1ixJ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34794606A32D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 14:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34794606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JQMe1ixJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796912662;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
	b=JQMe1ixJ3N0bYW8QfbAeomzd7xRjjACVdB27oJRI7OS05CWUSK9ZNmXLq9cSgHTADyb6hu
	lZwl9W8XqvGLrBSikUCyBjmrq6/oa5tsc0l7sfHIkemM3BGOB090e9eCn4c/Xf5/ygyIiJ
	5vTfPXeZGABEL41taxYTOXM6TinIhjM=
X-MC-Rep: binary re single
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-333-Z9M7-Lv1MOupz2bV8wQP2Q-1; Thu, 10 Dec 2026 14:24:19 +0000
X-MC-Unique: Z9M7-Lv1MOupz2bV8wQP2Q-1
X-Mimecast-MFC-AGG-ID: Z9M7-Lv1MOupz2bV8wQP2Q_1796912659
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53661e036a2so39154561cf.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 06:24:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912659; x=1797517459;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
        b=EqhjTW9Uphd7U8EIfH3nyce3HeQT42EeztGDXa4w1gcz/MG0tnd+LkBeIk+BW/GPH3
         dAi9nTKPb/1SKLOgDK7f6h2Om+xJ5SYDAi0BRYGLdKw64icnq5G2sqMQA+FIm0gs4UnK
         GtGPZyurGQm+Q7gfP+h7on6nCwJ1Rr3CmLjgxCyJvKsKwUUILwVE+AQrU+sbI/sD4ybb
         Rpft4mhJLHwHJ0fCsU/NdZF/KnR4XhnkJmNsvatzqWhXwiWDBPf4G7OwUW5drEgSyne8
         yLJFBZy7X49P/T1I0cfu3VqvqXBAVHdOUHEw8GMl3Gh1tkM9evUdUA8fJeog4ikBkSjg
         wJ3w==
X-Forwarded-Encrypted: i=1; AL+hErERl7surTUODgKWYO9/DxIbORBgritQwITFEoQxNSdnvGA8+Z8Mo6+/2AtZCEstgtoX0m8hwZtpsxoOTY73cKM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+aveffnQPR1sAiURQjg9E94pzp4v0s7Q2cEdvNRgYqVELLXZLc
	neLaDTwCW0FJp4LbbJgbqRSOYuICMmxN+6uwL1wlrZC+KZAhOlNORSvanmcY1ZBN2Wx6mQDKc20
	ZmOwZZ3iSbtBzPEJ7Z1WFF+H6Yb0a4wBWvAgc0v784gEPYtBZ4LVXOOrkD2/04OJ5jOx6aQ==
X-Gm-Gg: AZFdTZeQq2MhHo7XfwX47yb1Sg64F4IStGQFYspXcHShILh6mqJhy5oRA/E74YO4kLk
	GMeM2112ybrKsnLKIYC4cXUT1GtU4EXfVOPh33QM9lxVpndXXxenHrnOkDz7APSwoj71Zv9i7md
	D1etsW96Sk8R2hJwISvsGKVCbdZccstZbkh+nCHAbhAZTgqaAEsOzSvS/zLhnt1ujiJfE6wyjTm
	dk87vY6VO2Z6mo/2XrNz2c3zAcmDw6rkQsnAxBQ0XvmGuHqiBNI/cU9KQkFt3td/nzY6KE7NnUm
	hxxZA7hfPhHvmfLwRq7tjFm2xPNPfdkEd+zPnaX6of923gl1OSKjFg4U8ruoS49zl/JynlGiMNr
	VttX/RKfk+rFN+FqxLAUqawzSxpoHSpOyYwVs7BRVeWQQor8X6X1xrEXZyW4MlXSghc44o/bFf9
	T+A+edgNljEJ7HBryBQma2dMa6M29w+XkbcLEiUIAh0IWwtLm0BokELWOBkYUNv1qc08xYjYg=
X-Received: by 2002:a05:622a:4d93:b0:54d:812b:ac2 with SMTP id d75a77b69052e-55e7da2e746mr98043851cf.28.1796912659095;
        Thu, 10 Dec 2026 06:24:19 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:54d:812b:ac2 with SMTP id d75a77b69052e-55e7da2e746mr98042971cf.28.1796912658453;
        Thu, 10 Dec 2026 06:24:18 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4b5725sm48274421cf.27.2026.12.10.06.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:24:17 -0800 (PST)
Message-ID: <3d51f157ee18023bc3ac79a0496bae027fcac35f.camel@redhat.com>
Subject: Re: [PATCH v2] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu	 <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu	
 <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel	
 <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe	
 <axboe@kernel.dk>, David Woodhouse <dwmw2@infradead.org>, Will Deacon	
 <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, Aigeus
 <info@aigeus.net>, 	regressions@lists.linux.dev
Date: Thu, 10 Dec 2026 09:24:16 -0500
In-Reply-To: <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	 <sashiko-outbox-256317@kernel.org>
	 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
	 <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
	 <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: -8uOf7MgvGZA5ClP_zbY-CNUZW__XtaFrSRca6i8Xu4_1796912659
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 2026-12-10 at 12:23 +0000, Tobias Laas wrote:
> Am 09.12.2026 18:25 schrieb Laurence Oberman:
> > Hi Tobias,
> >=20
> > Reviewed-by: Laurence Oberman <loberman@redhat.com>
> >=20
> > Nice simplification using INTEL_HSW_IDS.
> Dear Laurence, dear all,
>=20
> thanks. The Sashiko AI review is really cool. It suggested me to
> double check whether this many PCI fixups were needed, because they
> were expensive. Knowing this simplification, I can see how some of
> the other quirks could have been implemented differently, although
> they may have been in place for a long time.
>=20
> In any case V4 has passed the Sahiko AI review. Do we still need
> someone else to test the patch and add their Tested-by tag?
>=20
> Best regards,=20
> Tobias Laas
> > Regards,
> > Laurence

Hi Tobias,

My Reviewed-by still stands for v4; the v3 change to only call
risky_device() on a match looks good.

An additional Tested-by is not strictly required, since your testing
on the affected Haswell system is documented in the commit message.
It would still be valuable if Johnathan, =C5=A0imon or Aigeus could confirm
v4 on their systems, particularly the GPU passthrough case, as that is
a different path from AHCI. Beyond that it is up to Lu and Joerg to
pick it up as a fix for stable.

Regards,
Laurence
