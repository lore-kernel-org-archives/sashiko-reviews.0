Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229886;
	b=ep2Yu6QvghBEHXdAN2qFNNgL+hE94Qd32YrPsnFWIzL1a0kqG8gscNDV7rU+6fwXgZRa
	 ZbrNoN/VJFD5Pg12JMIhR9jRi+T00ct2tudZABJacQTowKuBh99Z1Lek8V9P7nCtH0sTi
	 nyucnnNE+BbyLGyys08e4/3qL3e98kh3Wa/EywR6e8ysBZ4A3ENS/3ChekYr2lp55eqbr
	 j2Qrx0hpXhPh1oe95BqnTWEf0c1DvzIXDVWQXFfcfc7TWxU7Tl15F2yFLh5gM8AsOssWa
	 gVz5646ysLEGVCu9I/kqA0HU5R0iKfzbGr3yGjAdLR5Hre8648guLAck//6uRdkDlHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
	b=5DjBniTgJUcPXCBjgHYPhHxBEh2fRU5ehRHlE6DJEfg4x586uBrHxUTdcGTcKEHti/eu
	 XAdiWKAEbR6unKqyMN6Q8wX6P+LqPkVdanCa8VWK4JdtCoEdeCMCl/ddS81OY70DATgoQ
	 nc8Yg1NrHNZZ/nTsBZf0jusOZ+zOwPATDq+DgvrmRTRWGTJE5ahzyR7CfjrBHkD/FWRy4
	 hlOWP6ffBLf/6hhKTxEAyAEGdk/FNIRLwHTnsYyoJAEWYjEdnScvC/puaNc+QjVPd0eRK
	 cQgtxNxrtjnPrhIrIQQrPIbtliIDPcIbslFonL9FOUiyGOwiEEJBKrHhjMOX/YChVtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqvlUl8V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4F1606A323
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 16:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4F1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqvlUl8V
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38644aedba1so22374674eec.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 02 Dec 2026 08:44:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229885; cv=none;
        d=google.com; s=arc-20260327;
        b=UksdFSzhr2HCpWqLmnRwRTREz6Y5O184DzMiSBLXwkmJ1DcSOCs0xuHdVnrz5s89Hg
         jf8Zq1xMfmt0EIef1drfH6ePp5bG2HVcQw+Cqb2wQkuIesbGg3n8RL8imcTe41g5zdQx
         BDvIjlHZCG1hwqJpp0PyJ6NAVTRJ4TDEoM9Gz/yJ3z9aY7HuV7FALQaOTdiDCpEPLJKg
         CLyFcZHMuIaGLLlxkpfnJIWD2KHX6uckPss+P08QLxSfavvcx2/gstqhEi6wK2OvIYpS
         wjJIxe905itB3fIyE46SI15WtU1H8ONU7TC1S1VH1wR9QOGMdG0Vo7y2YFe/4bzXCx6W
         g1OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
        fh=EtSRKTdzBJlCJWD/dsrLRrD1Ar7bBWD8vS87NoUxsRc=;
        b=oWseDQwv7lZJ6BSb4j6xa5lCWy1g2x+Xzx83jmanS++OnHMrZt/tWsIKfkwlDj6fWq
         3YxH/ftEd3th61GRw79QENikQDFXfK34IMT7mb8sOZRrA0akoK8XgAF9eQWl3P+hI4OU
         Ll7aUvX6N/smyPcPszh2kGBPIId+FOwhUpYdhJeak9SEPE3/2HXbzmxwqTiGZA1I6zKy
         A+hweaI9V0tsjnjMW78vdYRJ3T2IHr2dbld82zxpKrlKKsrJL1jW8lM7vppUjPWhRk8C
         uKW3eoM/95KCsjtjj2jgWuXs+ADJis9ZUsCRReB/IzhzNMrUc1M8xkBIkI5lu5PVPynY
         W9Ew==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229885; x=1796834685; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
        b=cqvlUl8VHAKPHQ8bR0TKEF3y3Ry3PN15vKtnUn2Utau0rS9qnkWBwDdBHlU96dcKh/
         VxeFHanTo5LcTOD+Z1TuJhKhzR+mDcQz6FtdhBTZGMciGxh9yTnBLrF0MuT5jFCTH9gj
         lT8bQanqjdhLWURvdmIFgvIEUoUUJqzid7L2Glsjs+CYPsmyDutVYiuvxl2hIimLdRmt
         qTBQWgAg8qrVCkSFmxId0Tf/jRn1YVtCL2NwcDygF+C843BxFaM7/4vtCoVDpt1TH9ag
         Ilfu0prh4GshJJimuBZWnzv8lufNHyoqiy7SobsrSLaZ10cUwzLBfCuIWSHZT7OguSbD
         mmTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229885; x=1796834685;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
        b=STXEBSrAZyrHd7M50WhqkFxSRLU96A6ou7Wg2IOVEIT3Xd+kkFj9fYrNR+IExie1EQ
         QOCqVD+99k/bgWBVoxB0DEiHHUxsWIlx5MSzNi0R+nQs0Eyydv+thqv1Fw3VLIez/rFG
         VKO3wFqhVefyZfyDb7QcOztmQPiIyd210DJye3/qpbAdM23RNq5Y00PcAMbQaQr88ip9
         RsWkU44vBX7LDQbGAoJB7D4mjrt0fV39i1NUUzmSRJHJbW/n9D5o+mDiM1LJ3gMIDQYz
         GWmOlmK+ZEAVUV7bwDlr66QA6qOMPxVJTs90IOIeDaamgGxuu8rlAltCqPu+dOyHpYrm
         MIaA==
X-Gm-Message-State: APuU4Z8JfPRiYV95RM+KWP0stOL2DMvGgk2N1m/X+CZFzqS5JwemQ4ic
	6V8/uGSQ8AgOdKdPy3XOEfa7g+0WxWdsmVhBUeIiagd3FUCvbM1/sCJRDIMKct6UnYYDXfyCMRb
	W0jvv+bzLUMzy9NTE8Di/t6gRu5MP/ys=
X-Gm-Gg: AZFdTZewPTq54ynl/C2Uj6eGoGMw20J5bit7DyBtRrbkrKDfjHrFdQzhZcme9Vu5dEC
	/e+9wGgAp0xsnwPyu+4Yk3HViMYsFLVsMfnIzgFENc3Kc7hTGTgCumavN+mrx8FxHH0gGMUyzm5
	bSnAdN7hJVhvugs7AjsZoDu5oRuth/ffQVTqni5BzxCKU9B6AaQ2r9zCfCuLasIXmqHHZpPbyHz
	VulljqYoFhKKKOuTmWqU5a3D2ZHD0l1gUedMmmGcjxiVYMNL/y9Ya2g2TAgIz3nn5aNPySOhwO+
	qGUSuAVSm9N0SfvsiZcQTYVFKTgkRUkSkZ117snoofPhEBQBEFFDGajS48YtR6zGuPfnYFMxSBW
	45Y1uiNDWqg0vLMfNXSIFvWJ/T6bjvDrz24BI4waNnN3u0XzevPJylhNGb4Ykp6EJ5MPX2CYgP+
	P3SF0lp9EVvmDkRY4ao6nYrpGO2BlS/g==
X-Received: by 2002:a05:7300:fb97:b0:381:6ac8:ef2e with SMTP id
 5a478bee46e88-3856ff5db0bmr55859574eec.25.1796229885332; Wed, 02 Dec 2026
 08:44:45 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123150224.199601-1-clamor95@gmail.com> <20261123150224.199601-5-clamor95@gmail.com>
 <sashiko-outbox-229503@kernel.org> <20261202164246.GN43081@kernel.org>
In-Reply-To: <20261202164246.GN43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:44:33 +0200
X-Gm-Features: Aa3M54r-stY9--vJmOy4zup4uBrpQj0HVB53PFw80UOERiM-W0Hb3tt6SrRJxxw
Message-ID: <CAPVz0n0xfz56ok_5qZFCa8MSK=zf89_ZiPFZWh7m3Z78CJeL6Q@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] mfd: max8907: Convert to use device managed
 poweroff handler
To: Lee Jones <lee@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:42=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, 23 Nov 2026, sashiko-bot@kernel.org wrote:
>
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mfd: max8907: max8907_i2c_probe() drops
> >   maxim,system-power-controller check
> > --
> >
> > commit b8bc64d186feb8ec318721e193d4a0bf70c6eebf
> > Author: Svyatoslav Ryhel <clamor95@gmail.com>
> >
> > mfd: max8907: Convert to use device managed poweroff handler
> >
> > This commit replaces devm_register_sys_off_handler() with
> > devm_register_power_off_handler() and switches the DT check from
> > maxim,system-power-controller to of_device_is_system_power_controller()=
.
> >
> > > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > > index f1cabb666d8ed..5d17971a8e9ab 100644
> > > --- a/drivers/mfd/max8907.c
> > > +++ b/drivers/mfd/max8907.c
> > > @@ -189,8 +189,6 @@ static int max8907_i2c_probe(struct i2c_client *i=
2c)
> > >     struct device *dev =3D &i2c->dev;
> > >     struct max8907 *max8907;
> > >     int ret;
> > > -   bool pm_off =3D of_property_read_bool(dev->of_node,
> > > -                                   "maxim,system-power-controller");
> > >
> > >     max8907 =3D devm_kzalloc_obj(dev, struct max8907);
> > >     if (!max8907)
> > > @@ -241,12 +239,10 @@ static int max8907_i2c_probe(struct i2c_client =
*i2c)
> > >     if (ret)
> > >             return dev_err_probe(dev, ret, "Failed to add MFD devices=
\n");
> > >
> > > -   if (pm_off) {
> > > -           ret =3D devm_register_sys_off_handler(dev, SYS_OFF_MODE_P=
OWER_OFF,
> > > -                                               SYS_OFF_PRIO_DEFAULT,
> > > -                                               max8907_power_off, ma=
x8907);
> > > +   if (of_device_is_system_power_controller(dev->of_node)) {
> > > +           ret =3D devm_register_power_off_handler(dev, max8907_powe=
r_off, max8907);
> > >             if (ret)
> > > -                   return dev_err_probe(dev, ret, "failed to registe=
r sys-off handler\n");
> > > +                   return dev_err_probe(dev, ret, "failed to registe=
r power-off handler\n");
> > >     }
> > >
> > >     return 0;
> >
> > [Severity: Medium]
> > Should max8907_i2c_probe() continue checking the legacy
> > maxim,system-power-controller property as a fallback alongside
> > of_device_is_system_power_controller()?
> >
> > of_device_is_system_power_controller() only checks the standard
> > system-power-controller property.  In commit "regulator: dt-bindings:
> > maxim,max8907: Convert to DT schema" earlier in this series,
> > Documentation/devicetree/bindings/regulator/maxim,max8907.yaml keeps
> > maxim,system-power-controller as a deprecated property rather than
> > removing it, and commit "mfd: max8907: Remove platform_data based probi=
ng"
> > notes that external DTBs may exist.  On a board booting with an existin=
g
> > DTB that uses maxim,system-power-controller, max8907_i2c_probe() will n=
ow
> > skip registering the power-off handler, leaving the system unable to po=
wer
> > off via the PMIC.
>
> Do I assume that your silence means that you do not agree?
>
> I usually like submitters to at least acknowledge the warning.
>

Literally in the commit message:

"There are no in-kernel users of maxim,system-power-controller property and
all new users will use generic system-power-controller so check for the
legacy property can be removed."

> --
> Lee Jones
