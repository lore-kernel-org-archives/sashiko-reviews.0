Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798153397;
	b=d8MzjLpckpJjzY5jqUWsaePfwZ7jrKYpXcUbaa02fbJYSCy/0gU7XjUcup9+7sKT44Hr
	 AtfGj+IG8MSu8wXbhIk60P62eRKLsc0Eb1hWFmVPJbMzVPwpO9C8r8vHDCqy1gKRTHuC2
	 vJmVme4/qdl1GcV16laN0g73SeFXDlJoOIgvdZoXzphUEkpW93kukRQzGtBKWR1FyF0at
	 z5mdrdNOoaO2VcL8OZO3YHle8DZ3uWBNtWGl5RKNl8Nq0AVUcFimoKZeKWgVKtcCyG7Bd
	 iPWDpsbK2xc79nZWdCcJO8yRF9hF8uFs6RUTj/jo7CnGb02p2WvbqUOF87C35PjEh1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
	b=Imnl/jUQlFceNMdojH/QFX779Lj8l+isrDp3gGtxpJxxTQCcDIXR/0cIL49fgGuDHkm/
	 yUK5OjAoLqscfPBYhLNa8F+PdXf3+b0mpw9rLJeR0u/Wokze7OHr9bpckk4mLvXDleT/J
	 1lFCCb+0zHvoBBcXe8Xiaa2vEf6avURWpYrEmSZNPjwv+CtKHdaFriHwKzKEydOyaG8Rk
	 cmtWBm1EI/WKxXWrq9Yw75Ttni0L17BSd1/y6N9UXkhQ3Kw8gSuTPBgqJF4hZSkGHLzp5
	 Sj4RGB4p3oiwCc9li6TwuHEo+eo92CX/xczDpX+v6fgpfQul1fYGhl7DkPE7ixMWIBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUXvPOZW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F396606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 23:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F396606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUXvPOZW
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b92f9a2d8dso13786887b3.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 15:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798153396; cv=none;
        d=google.com; s=arc-20260327;
        b=KAiUtjhxizb6ae2DstSvKZNriVFxR5WZDCLJb42h4x32Zofmspz3+pZ1IL8bk4Y+Ue
         XYW5K7X62d5EFqNlAe0Uh4htjo5n3bWI9ZqNseF6FrGBolH+wh4cTuv78y8mPJsvDjJz
         Z9J3eMllXKtVIQCqRnC7ThVbBDOKPn/MjXuNFAjB+Vu5jE7T4ntdbU4OCvg7ipaVYZPF
         L1riuGXAxCCgNLWSko21uuIC/cznnJ4oXSdaYzMo8dQuDEK/bkKCaOFCmXclJA6a1IP7
         R/GhbwaObUrnL/I4fIW+drI2hfoLvHivjCJjiB70LV80Du1dqF4Ctglo4GEZT2EcFeKb
         Ky6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
        fh=At1/IdrWJhbJCySSn+v0Wa5pU+JCViXdO5mPXg8y1tw=;
        b=j4Zhw83NYjULegsdy5tC7B8bVWwVsIcieZw+s/igXjdrENJEArvrhQwtxwxcFxnpjg
         HIA+t8fqNICoRE+VrkaaHw5X33r1/Xr8yEwY+TqjQy0SvYMk+uIUszHVmFBck1avafkQ
         0WbJQN0UYpNY7nzs5C1n44jG7w0gIAWb+fbZfVqsiLE3/uG9Nium3fnJsca7dE64WjTU
         /iUnuh+udHYvYPE62Uj88KBdWOZgIPfX/11XgBpCv9KAnuHLjfVpESzgEkFIx1i8liYi
         h9nPMSmeHY89VwvjCMpkn0hsxXzjJjZHz4UM5TUEUXZ6MyuCpQAfslpht8waSl/gIJgT
         SS/A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798153396; x=1798758196; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
        b=VUXvPOZWO8rqwA/ZtVLgzMOmB6f3fnbH1ocm4n5Ml+HUPOvA61iD/VJFZrKNAUJNYV
         CwOTwxldupQGrTo20sbTGL+9DhUtYn1GOY2W0IgqE2WwefKhoFUsErnjmbRyT6KYrwFh
         YWcW39s5izCADZIxVG2vmwfhETtO7a0mACJWaIOWMp/wtN9LhmrUlOwq0sKOgAMpN76B
         8CrU4F4G4HukQ4KnFs+hxbFoVUuciZjfeYBMm27tW8/DwWwolfgTRefy7swwLI37bPed
         tksRYSR7G0u8tHq3lWhgxAdVe1GJeuV4o7l0HxnFgV/OHuUhNGUmgtsLDnRxFK4J0S0C
         dYmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153396; x=1798758196;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
        b=bYg4Y4ZdzNmExusBvy+iR+fIVqGT6wnp1ITF2erS9duFQ+DHNcWaHDfM2Tycve0fWs
         sIM/jRXXBJUJ0nzQXl8rWk/8WmODsfOiSLDEZs77lxNPSEUsfRF6vq9aJi2sjIM8MUWQ
         /+9TwwmfVccbW1ZSfzYwm9VHBY0d/whnn0zo5gFgWD1FlrC/Iwga21wLVzcRNMJt4LRy
         9tePYPYO/DBMJ8fMEkupuf1gF3l7psh5shf0kfMqQ1EDw85cmJ1WAoHI2DTIVyvAybAG
         pDRUVZNtTsBbN69kFEPYi9BORiwIKSFlk829sZzzw5eZF+OODDkTbdeahYJToC/3SrwY
         IDSg==
X-Gm-Message-State: AB4q+uHradpRnGOIZrUPSDmlbFLT0hxJ6biyaA3ogyMcPicly6/DwGAS
	m2VQtmd4XTlqp+7FvZT5hOMHz+xsWhAmzVicfXiFMeIS8eJzJhLVnC0jyfDFK1PG05P8QmdY1cP
	eFLJ8rS6sxPg5jvaKCBnDgFAtze1hjTbpiXbuE1U5QA==
X-Gm-Gg: AZFdTZeB23h6zC92UGf06iv1YRP9ngyeezQctV9mRGl0f/MFCxcuz6H4PbNmOeqji7H
	wy+CBps8wqPXk9ook1/zM52ZXargQhM8G+VF5SKCLtGVgfZUAdl6I4AjxTqiE8sFcQJbErD4Zma
	2ES2MY3HjcuJLfQFjau4/ojhd3xgOuZa7G3ZqBGklmr7NkLAQxo4HStGqV+S251S+l162dQa3X3
	jlPjZwUyMkffNa2gVmA3x7Zx2n+rW7Frb0ZJXwjDsVi+YBQtGsLLVWC/BGAE1kwIIfotFBSoF1u
	wyXEF2WEvmP7HLp3ZR6JJ2F5hIqUfukN5mgb+21AEmujGlpSatboEK4/kRaM0kCpoy0itjVvqzF
	7qFBTRM2ApRosArolG2oSfXn0fxd/4GN8pfs0AnDnzydLUi1ihz6tdRb5MvvSRAytAwapyAsGfq
	8KCMo6tuuwDVShuRix+MyNmao1zC+YWgQN+T8dBqz3xeqCEg==
X-Received: by 2002:a05:690c:ec2:b0:8b8:ff0e:4307 with SMTP id
 00721157ae682-8b911a6d8c2mr41398427b3.25.1798153396279; Thu, 24 Dec 2026
 15:03:16 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
 <20261224-mica-adsp-v1-3-798e8b7f7390@gmail.com> <sashiko-outbox-287679@kernel.org>
In-Reply-To: <sashiko-outbox-287679@kernel.org>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 15:03:04 -0800
X-Gm-Features: Aa3M54rKwCnW3lBzg4d5b76jD_4EI0EPtLls3hYVqHHYWMAQTxPi30kDjZlcN5E
Message-ID: <CAPaKu7REhJUTDyS3F6hnki7vqrQdfR+5UNHActBzRqDLfkFMAQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] remoteproc: qcom_q6v5_pas: decouple has_iommu and use_tzmem
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 12:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] remoteproc: qcom_pas_probe() clears has_iommu under global
>   IOMMU passthrough
> --
>
> commit 6f23b40746d03d1c8dc153c62cf172647805de9a
> Author: Chia-I Wu <olvaffe@gmail.com>
>
> remoteproc: qcom_q6v5_pas: decouple has_iommu and use_tzmem
>
> This commit separates use_tzmem from rproc->has_iommu in qcom_pas_probe()
> and clears rproc->has_iommu when the device's current IOMMU domain is
> IOMMU_DOMAIN_IDENTITY.
>
> > diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qc=
om_q6v5_pas.c
> > index ff2483529d739..eda35ee2ed6dd 100644
> > --- a/drivers/remoteproc/qcom_q6v5_pas.c
> > +++ b/drivers/remoteproc/qcom_q6v5_pas.c
>
> [ ... ]
>
> > @@ -948,6 +949,18 @@ static int qcom_pas_probe(struct platform_device *=
pdev)
> >       }
> >
> >       rproc->has_iommu =3D of_property_present(pdev->dev.of_node, "iomm=
us");
> > +     use_tzmem =3D desc->needs_tzmem;
> > +
> > +     if (rproc->has_iommu) {
> > +             const struct iommu_domain *domain =3D
> > +                     iommu_get_domain_for_dev(&pdev->dev);
> > +
> > +             if (domain && domain->type =3D=3D IOMMU_DOMAIN_IDENTITY)
> > +                     rproc->has_iommu =3D false;
> > +
> > +             use_tzmem =3D true;
> > +     }
>
> [Severity: High]
> Can this clear rproc->has_iommu unintentionally on systems booted with
> iommu.passthrough=3D1?
>
> For Qualcomm EL2 PAS remoteprocs where qcom_smmu_def_domain_type() return=
s
> 0, the IOMMU core attaches an IOMMU_DOMAIN_IDENTITY default domain before
> probe when global passthrough is active.
>
> Clearing rproc->has_iommu in that case causes qcom_pas_parse_firmware() t=
o
> return early without loading the resource tables, and rproc_enable_iommu(=
)
> to skip attaching an IOMMU_DOMAIN_UNMANAGED paging domain and fault
> handler, leaving the remoteproc in SMMU bypass.
>
> Could qcom_pas_probe() check the firmware capability directly instead of
> inferring the fallback from the active default domain type?
Will do in v2. It can also fail early when get_rsc_table is not available.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mica-ads=
p-v1-0-798e8b7f7390@gmail.com?part=3D3
