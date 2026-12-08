Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752770;
	b=Y2TKsGqzGRg7runxRqIez9Vp+tYIAJCvede2CynmCJsP5ewbV2NteaGWOXdvg31B0hMw
	 DEjFeBNj9/WKmcMtX/V4NzOtIpTge6dMZ53UyDUZRdj0J3kNJ++qu84pGCHikeJuAkUnv
	 MHD1TpvchLvcO0zdKAHs4cjAUeHNfoaHwDAuFOCx7V6IzrpWQbx28RkTAWFjB5TpAqLX2
	 RZjiNwoZP0WCa68iaKcZZlIGJrFQu15db038A/GMwJY63IE/k5PyAKM9d3CvqsHC2rBth
	 zFIqdXyHQWAeJ2mDih2OXai4pLC1GYx3z08pCK/ZR1FdC9sJVGZIGZs8cdEm6pMY/MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752770;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=i7u6O8giBMpuNj0ITDgEs/Uo571Gf8hKXWEHvlrNx5U=;
	b=gCk+9TIfSw/adDNZaYhkwgypIDt+PMba6FjyyKRwzO4CgmDA9Rlqg4BFIcJX2Blrui+w
	 QWZUOFlB61E221LTetsvnJewXuZH1pISsaqKPuzXnU4oY9YG/D40httccGhD2JPmbrpr6
	 ePOPKMHQN+ie/K+jz4vrMXlku4GpZfKAlQM/79gm11CMy6MFVY6H1UzvbU4xbThoMvn+y
	 /G/MuBPiOM67aaZQRUFQzEYKki9J5os/lEWqcVso0Z5d0L7SFua+ULvty0ZRT/4Egk2/b
	 YDe+9okGQw/eXaNSRwTvcCjF40WgYFSGRWptwXL+gEVh3YeNRR+S/LScRH0S+41AXbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PoH2uvTK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.121
Received: from sender5-pp-g121.zoho.com (sender5-pp-g121.zoho.com [165.173.182.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A0C606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 17:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PoH2uvTK
ARC-Seal: i=1; a=rsa-sha256; t=1796752761; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=D/HGY1Zj2eA7KbpoFXl70pGjRHqSMFG5H7/y8TeqLa81NbWmhmlvOX7T0XiZaTXd6Swfl9+CEP9qI4J870F2+f8FcFzCVDtDfM1k/RIdjBh4doEC9nneC7zlmGgEyv1+ZPlVKi/xqBB3/XsJ/4Rr8RDd8Q6BNp+MoGm68lxYi3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796752761; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=i7u6O8giBMpuNj0ITDgEs/Uo571Gf8hKXWEHvlrNx5U=; 
	b=knndvcIRJgG66k2Q3XshslctSdkgU5h5riMmx4GV5Mzq4ieMIJuwn7d0lgw7dbpk/MNUNAVAuGjUTcmhk7d6GDyBZYhm89rohEkBNKtuldqrO5LtOOAyclhsDTgIKTyB1KHE1n6Zo5pjzefWWt4W0RbNGVdimqzGZ6uIbqWqz+U=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=PoH2uvTKL6R1JbqfKP0lTe4DNK4h+kdZA3v4Eh/fAPbmQQnY7ydFYdGcEKBXayRDUyewJgMnlm1TI5j6Sxeg4vWQHxA1wmCPqmWIezyN9IrApTQNNqDqQSLUhBMphg4cNRkdlwvR4mXiXDyo3Bqy2LTWT+nnCkOug2EZISAk5K9vntMbcmNBcJQStcfbscmQcNMIzCTMsi+yGKc0PgzEf9BBStu1/jIhXep09KBiePFA8W9QyaPp/ql+d5ZbrskRFnPBrxb3AJUJZbw1/HU2ENO+TsckDnSowFHTcFbeFI8Z50kHvsjUWvQEBIBsy+dxm13U9NNehR8BqcB4XhG6uA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=i7u6O8giBMpuNj0ITDgEs/Uo571Gf8hKXWEHvlrNx5U=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796752757579909.1003025724476;
	Tue, 8 Dec 2026 09:59:17 -0800 (PST)
Message-ID: <875145c3aafc573cffe893080fca59de7b65e804.camel@rong.moe>
Subject: Re: [PATCH 2/3] leds: multicolor: Refuse multi_intensity writes
 while sysfs is disabled
From: Rong Zhang <i@rong.moe>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Hans de Goede <hansg@kernel.org>, Jiri
 Kosina <jikos@kernel.org>,  Benjamin Tissoires	 <bentiss@kernel.org>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, David Lee
 <david.lee@trailofbits.com>, James Ye <jye836@gmail.com>, Armin Wolf	
 <W_Armin@gmx.de>, Dominik 'Disconnect3d' Czarnota	
 <dominik.czarnota@trailofbits.com>, linux-input@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, linux-leds@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
In-Reply-To: <20261208172701.523788-2-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
		 <20260709103011.60FE51F000E9@smtp.kernel.org>
		 <20260723112813.GA3363113@google.com>
		 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
		 <20261207-leds-unregister-v1-2-aambrozewicz@nvidia.com>
		 <9657f122c07b9a933632d2447112b9c5707a79ff.camel@rong.moe>
		 <20261207210156.3639516-6-aambrozewicz@nvidia.com>
		 <a4da758e6ede676db923e426cd8508614a751cd7.camel@rong.moe>
		 <20261208172701.523788-2-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 09 Dec 2026 01:58:13 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Adrian,

On Tue, 2026-12-08 at 18:27 +0100, Adrian Ambrozewicz wrote:
> Hi Rong,
>=20
> On Tue, Dec 08, 2026 at 08:26:31PM +0800, Rong Zhang wrote:
> > Could you please arrange them like:
> >=20
> >    My PATCH 1-2
> >    Your PATCH 1-3
> >    My PATCH 3 with only `guard(mutex) led_update_brightness()' and no F=
ixes:
> >    tag, see the attachment
>=20
> Thanks. I plan to carry all three of your patches in v2, your reduced
> 3/3 included, after our three fixes. Your 2/3 would then convert our
> check too.
>=20
> > Since both calls have to be stripped away, there should be no blocker I
> > guess? You can add Cc: stable to my PATCH 1-2 so that they are backport=
ed
> > as needed.
>=20
> Right, that blocker is gone. In our order your patches need no Cc
> stable, and stable takes the fixes without the two cleanups. In your
> order, our check sits on your 2/3 as a plain "return -EBUSY;", and a
> cherry-pick of it to a stable tree without your 2/3 applies cleanly but
> returns with led_access held. Your 1/3 also does not apply to 6.18.y or
> older.

If your PATCH 2 goes first and mine is queued later, there will be a
back-and-forth change.

Usually it's preferred to avoid back-and-forth changes as long as you can
rearrange patches to get rid of them. For example:

Your PATCH 1: leds: class: Refuse sysfs writes once unregistration has star=
ted
Your PATCH 3: leds: trigger: Do not attach a trigger to an LED being unregi=
stered
  My PATCH 2: leds: multicolor: Adopt guard() for mutex
Your PATCH 2: leds: multicolor: Refuse multi_intensity writes while sysfs i=
s disabled
  My PATCH 1: leds: multicolor: Adopt sysfs_emit_at() everywhere
  My PATCH 3: leds: multicolor: Update brightness when reading multi_intens=
ity

In this manner, all multicolor stuff is also gathered together so it's
somewhat tidier.

Does the order make sense to you?

>=20
> > For this patch, taking the advantage of guard():
> >=20
> > Reviewed-by: Rong Zhang <i@rong.moe>
>=20
> In our order this patch would keep its v1 form. May I keep your
> Reviewed-by on it?

I don't have a strong preference about this. You can keep my tags anyway.

Thanks,
Rong

>=20
> Adrian
