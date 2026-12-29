Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509935;
	b=zytmn7bpyAbX1UK5LBMb5rSYH5bJzKhiQxkYWnlEhMvds1UAzgR6I9BZh0/GP6YRTsh7
	 3As4wDWh7faPPblHSOjnAdioSXF18I1uX3J5sg4UTLTfXfiPm+ocpWpq03+/3mnUColUt
	 ArboUFNJD2cY7TvPzT8q8J8M2MMoUWVLjvr6GLNI0h5Q3wueN1gu9/dhABXCyNSV5WsVS
	 JpleiR7imBrEZcG6yoqHVUsT6XeAVSA4Ec2aqhzHAEmFSF4NpwFc+yY+omP5pdJPvkGOr
	 RTYke/mJbhiFo9dmP7CRsjz/XcxbO0BJVLC0KJf7kqTw72ykfAkAKLGljDjcPfnVHzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
	b=OoDi6n8QJPbpn9i+dgir/if/PNidjTj/GSAFaMnDvzO4uAdlct3PU6rU+xKwd+ekGiwe
	 FRZKFHK7GOzZMXIE3ULYwQf0418KzmpFL9cv6rr+XDIP2DS4zpQtbeHihmW1ce34E88pq
	 y3YpxNRBto4137Q5m5XooRIizHh8RxbMHuTivhIAQppaA+APEzeGhsgDre3+qgBM826/n
	 1dk/iRITg8np14n3pMJj5XXB+Qbl/DKawQDpS8mE7HI4AzAM0jH24LWGxW+x9HQUA243Q
	 gjgStKA0/Qhoymrq8NPM+W1tYIFmn8+Y40+KlauXOSOFnzC6rw3sG69H830nzGZutqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rm8BVZ3o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9545C606A335
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 02:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9545C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rm8BVZ3o
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-68264140deeso1135526d50.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 18:05:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798509934; cv=none;
        d=google.com; s=arc-20260327;
        b=L5VBk3Yck6+lAAEBm/YBy+g41D2xcYBVr9ZjBGh1Tb23j2HX6JVDHZSH2f8+WYi+Uj
         IrtMGZrmiI3WEV5Kj1PHC8JRt+IQSV5dl9m31PC5cGIi1j0iCQ+C3LgpCZ7u6zIM6zBr
         gXz8TXYgMIeZp7sn+w/ptlsGo2DCCkhq26I3xUcnLSdzBPc6rj1oHeyqcRciOWmKacfC
         n+DburTKvKj4qpV2u3PcWuWYIlKM+KmttF4cst4qUI7ek0fNJNtMgnvWXfyUOWHGHmdL
         eeZxJes3LPeDDhALDuO2s4h6bwkWhyzVyGAr41eCTO50tXiny9M7SLZvPSZzoabIsujQ
         KyzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
        fh=0tqsJFp1A+pzZ3n8HS4aj7ozD7nxneFXw1MgUJYY8dY=;
        b=HG1aYd/R66bzlqb/Q5z8Oa5CsPF36XkvEGZYETrPFDk/pDpSODaMojh5vsJVPGnL5P
         lIMGbzlyFF5DVVy8jrwafbkoJfUdWC7yN8QKKHVLAdM4RUeGGTjKwSDrjswf4RbcN/9N
         xwan207BZvbVCFb5pC7m9xbx7FhpzbygcNJum9c1PLOYTWPVLepJsVn2zknLNqcN0Ued
         e13SxhIx6lPg40cCsvfPeKYz9aC7LOA1qYnYfHAfObNnuPYw+/QoSmQXNlKToq85j5+T
         ybxleDDDkwPKP4Hgm+3Dhcu608OaglSsznoEEKAQsScqSXLgWnYG4gRrLihVpZCvDMHt
         TvwQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509934; x=1799114734; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
        b=Rm8BVZ3oCfkhx7s5RHe/FGmxiA5Stsc8jFFi2zvlMgaQ+rj0vl16Ezeid3CQ6WAtex
         W1S3tWzorwDvX5ky9gsBZI6uVHACc+Ri8CPwlyGtaO4O7gjWm9QBX6HDKclDUEWn+akE
         54xts6q9DInjFcfkp9kfBK2MOKBXfJvnrpGVc/8mGbmkfXBm5K7kDlcFPt8MucMx7wE4
         A52+kRhkK2vZqwF4HQL3hmhxyztolLtFZ+7BNESxyLDEicQNk+BLJGEsv1EBn1oLd+h2
         GIxveWfzQJMw3D/Z1pljveC131CrZRmer5YnXp6AJD1EJThuUq9A5Iy7SvXd/QTZjRzf
         hVuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509934; x=1799114734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
        b=kl+J9WtYzhT0lMBScIcvP+Cf5xQG0DrBFeiY+UA+0aUSmiC5go4ke3ubtIvkuLqfDG
         6P/T5/Nlx/u8A8kOGEz+H0p51zOnuvJSn7tZPlR45OlWtt/GdWyHa1692oXaOoFAGSIw
         +9yZmdir0Q7zOO0y6zUdGc6YjNhSghPzwov1ErhPBWcr+071g5UxZGU6GHBH+5n19r/l
         YisFQlPleMY01b8ARPk7j3tPkfff5S9opH3PWSTpv8o8ZYjwtLtzyNeq+cw4DOUjkdRK
         PfujrCsQp3WcV+I+6V+KvqiBZDNxzdZtBTLgQnb4Sg/+hkFB+vsB4K2tnqxBNPNgQrFq
         x3hg==
X-Gm-Message-State: AB4q+uFv6mW3TPrA6NEmZWY3e0GOEVVWef+dkrD5aK+h4asD9KbZZwfZ
	umRE4wgbSftERoVP+L3Xw4q6k5L66JCavkcBprtLMXtGYl2LR55XSEplSYuNAFGrTOqhDnnrHhY
	AdbLsCJyYNI6TBzPh+Ul4BjLRR3Xr1cV3gLOsk7RpDOLX
X-Gm-Gg: AZFdTZcoDmWRs00rVcPQMSk0KmDvqk8uSWrMkrOT4gEBHijq8AfSxbkOPAhBKSkAKz+
	QmF5F0uiKWZo3F8hd8Q6xEfnMtsuT2uWgf4IGDNk3+FX2nRHf0GSR3kUUFYeLVJmuowj6XyatgM
	ik+naGoH5E+RLa490qDKDZJfwkA4GJbxG/S5cSr2gIuk5l2sE01mEtXg1buRfVZ4PwdETv7MzLE
	GVOI/Zw2Kn8dn4I8F/2nVnMFHW6l9MznfBNdycCCgLZCG60VhspKVj5tCY1SQRjDyCnWces7M3+
	KFtcXrokccokSsJ1RnJ6bRrFFlVQTHCxXu+qjxSxGC69r/W3/Kio2cwASIT/om26ytC5ERWOLE2
	FCtHd3y/+wQbMeixveRXTZtbfK/6tqbJhz62u1IuVkSrJ81yM4nbSMGXwt5IvcxZuxhps0GXqKX
	OA7wVKv88eXL2rzZczZa9syb36Gm6elJzzuZ9MMsFF7m0A2YA=
X-Received: by 2002:a05:690e:1698:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-6820ebd7abemr7193543d50.103.1798509933548; Mon, 28 Dec 2026
 18:05:33 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-1-4605bb83dce9@gmail.com> <sashiko-outbox-291045@kernel.org>
In-Reply-To: <sashiko-outbox-291045@kernel.org>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 18:05:22 -0800
X-Gm-Features: Aa3M54oGmlayD-bMW9OLn7MV2-CdWXLN6Glq55h_dhfO47G7G5zxnedzAUVM_pE
Message-ID: <CAPaKu7T-aULubYDLtqXgMoZ-WaVPe1gGtDT-22BBirLwOD7hiw@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] firmware: qcom: make PAS get_rsc_table optional
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 5:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] firmware: qcom: racy ops_ptr load in
>   qcom_pas_is_get_rsc_table_available()
> --
>
> commit ea75a01f58d9886e117a0f3071c9b0f9be8cb6e9
> Author: Chia-I Wu <olvaffe@gmail.com>
>
> firmware: qcom: make PAS get_rsc_table optional
>
> This commit makes qcom_pas_ops.get_rsc_table optional, adds
> qcom_pas_is_get_rsc_table_available() to query whether the active PAS
> backend provides it, and exports qcom_scm_is_pas_get_rsc_table_available(=
)
> for arm-smmu-qcom.
>
> > diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/q=
com_pas.c
> > index 7fb3eae7cedd6..ebf3df9821e72 100644
> > --- a/drivers/firmware/qcom/qcom_pas.c
> > +++ b/drivers/firmware/qcom/qcom_pas.c
>
> [ ... ]
>
> > @@ -327,6 +329,19 @@ bool qcom_pas_is_available(void)
> >  }
> >  EXPORT_SYMBOL_GPL(qcom_pas_is_available);
> >
> > +/**
> > + * qcom_pas_is_get_rsc_table_available() - Check if PAS resource table
> > + *                                      retrieval is available
> > + *
> > + * Return: true if qcom_pas_get_rsc_table() is supported by the active=
 PAS
> > + * backend, otherwise false.
> > + */
> > +bool qcom_pas_is_get_rsc_table_available(void)
> > +{
> > +     return ops_ptr && ops_ptr->get_rsc_table;
> > +}
> > +EXPORT_SYMBOL_GPL(qcom_pas_is_get_rsc_table_available);
>
> [Severity: Medium]
> Can the unmarked loads of ops_ptr race with qcom_pas_ops_unregister() and
> cause a NULL pointer dereference?
Yes, but similar issues already exist in many of qcom_pas_* functions.
They should be fixed consistently in a separate series. This series
can be rebased against it.

>
> qcom_pas_tee_remove() calls qcom_pas_ops_unregister() on unbind or module
> unload, which clears ops_ptr with smp_store_release(&ops_ptr, NULL).
> Without snapshotting ops_ptr into a local variable, the compiler can load
> ops_ptr for the non-NULL check and reload it as NULL when dereferencing
> ops_ptr->get_rsc_table:
>
> CPU0                                CPU1
> qcom_pas_is_get_rsc_table_available()
>   if (ops_ptr)  /* non-NULL */
>                                     qcom_pas_tee_remove()
>                                       qcom_pas_ops_unregister()
>                                         smp_store_release(&ops_ptr, NULL)
>   ops_ptr->get_rsc_table  <-- NULL pointer dereference
>
> Separately, qcom_scm_probe() sets qcom_pas_ops_scm.get_rsc_table right
> before qcom_pas_ops_register() publishes ops_ptr via smp_store_release(),
> so a plain load also misses the pairing acquire barrier if a caller invok=
es
> this helper without a prior qcom_pas_is_available().  Loading ops_ptr onc=
e
> with smp_load_acquire(&ops_ptr) into a local pointer avoids both the data
> race and the double-load dereference.
The expectation is that qcom_pas_is_available has been called. Let me
know if smp_load_acquire is preferred instead.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mica-ads=
p-v2-0-4605bb83dce9@gmail.com?part=3D1
