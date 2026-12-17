Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488573;
	b=n2YNN8ob1VPpMUBQ8wFiOEHQzydIdgB0ul4Gw98Qp5WH7CyP1qUEITufK92z0gyIADOo
	 D83oXHYPxsTSRI3/U1APRoEVEcClCVlkuzRoiU2225mkymoP+RRnrlVwZ6SSxyrseSAnn
	 spRVUXrxrdbr8bgQbSj+SZBS4SEoTdcR32BRnJAADTAIW6zRuo/6lKNWBL52lHW6TC749
	 Tn/72O8fOzME2Z2w8LfsTJjSiVyiREuGg4EYgSVqLFuBFVdEhVbks5YDG1j/FHPB5s/oN
	 ozNu+bn7LAdHrFVtFMmcJkTFEHFFRNHxj7YH8BIoqVvpkG3/Ichv+BQ+QmZVY66CykA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=04UrjnlKXUiZnSwBn0U7lLiDkSdLmQm9h+NdAZa5KFA=;
	b=qYnMTTAwIb2nVIoG8YRCytlMdZI5F+gVS6fL/zuu7WutfPgsnCOIzXRii7NNqCYQrYzJ
	 fON8B2rQSxOMoj8FC88qPaNqNmxnC4xmH51761xZBzYSS7kfZJTtbGoWIDRNrimERoHEu
	 h5SjdOqmZg094lrWm8hVpsg0xQz2bIhTL1tOtzUnIeWQ8QmRUxgbt7rp3jCrs+Bnwz5Rv
	 ARFv/Dc90SXkH09EyT+BlW6NkRsrrKtn+Ls4st1W4zXB2l6d1mBPM3aFqT8eWyDdBhNfp
	 4CaDvTIcoBb0YcZWYcEFKD29gR+IjDARGUuc8L/+G2GvczUWR678DvFwP2HbPQXORWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=py7bGlNv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E265606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 06:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E265606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=py7bGlNv
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56020306a65so168411cf.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 22:22:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797488572; cv=none;
        d=google.com; s=arc-20260327;
        b=f6X7rBlu/WilFQxduV40OJMFZAGpm3GpxpPBYH0skIDJxeCPqQHDwzJiyThcwODc/9
         pIL9WpyYYeNX2QOH5wY2/Tw6ED1tWLU95Lua3BjYX+hAfB8IfbwTup9bpS+jtV7ZHacj
         TkSaWmnuLmnYyoBbIqaFwpbBNLV/8fA+673nJyTn0jyD/2lplznuiunMvPgl/+Vi1ibb
         3tQ5yUlPaEIWC13qJ1s0WrDiOmcNmdixc8CmKrq0akfS4NGOAsnltClHSmselHGr4fFO
         oB9IBso3CxhzLz+UgNrIqYKXsZnCLar5CooWoWg6Fa6s1qzlrC69unfn/+SIwqKMbqal
         KuKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=04UrjnlKXUiZnSwBn0U7lLiDkSdLmQm9h+NdAZa5KFA=;
        fh=UuEIBvKRIq7mzKoTdrHfg8oBqEUwLmUXvEdzs9U2/e8=;
        b=Z0n9lrQM5IEw0ivMfvhGlB+tXLL5JtULQ+yv8uY01SiXj6V6SwM7DoT9s3/RClr90n
         uuATPTPsd6ek1H/cQ69FDgsGIeXWpOddi491+Mq8h49X6URhu/eQANJFDjjtaBqZyKRF
         qr0+3D/B/MFzCB2XS27pzdy/F69MjYHcqwK0YrGcmzfSyrT17egc4qZQNgMCbknySGCO
         3ZPBMokBvZ4F9pYbFRSxACPdteAtlahl1qtMGZSQOTOE54IaeSAlhdT/BaxyMGsg3TEG
         4/gG5JHvD7FOTTSxgYKuTHskxWxKIw3StNKaMOgmS+QTe+ihRml6yownRuyw7+4DEcgM
         EXgg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488572; x=1798093372; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04UrjnlKXUiZnSwBn0U7lLiDkSdLmQm9h+NdAZa5KFA=;
        b=py7bGlNvp5x0sxifwYA9wS5ZclNF5bDjXfiwEacUOolhMME/UhdWVKvcgNCnBRp95y
         0Hh0wszzOuBpOs7WV9cgC7VUo55dOS7cI00cS09bumQdb4ti8HfkEENLM+YaCtI3ak2y
         E79a4XuxF6PD14ftSbheARdV3iM9ss3Y8M+N7R4XezdDlLZ6NPdcRTdM3yzX6XX303MP
         5+4OjoLPUw9FIZVYHbswnEaoXPoEuJ0wSIXKo5azPgVKguHaK4zaUUbYCu01oUkCigY7
         QcUAxspedFIK2om3uGnQWSzA+N+25edE5twd3CknIB4pNbfeOXxS5pZDBewA8hI9//FC
         x5Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488572; x=1798093372;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=04UrjnlKXUiZnSwBn0U7lLiDkSdLmQm9h+NdAZa5KFA=;
        b=L8WM67spW73P8YLCCTOafQCSkkWNMSoDVzvVFEsCxxshjuUcDnBkvQMq7z777tY3vl
         XNjuMjLnf0JVTvooM6muRlURz0wVvKlL8bnYcuxcRgSk1p14Lxxop5ORp7Su1db9uG6K
         qd/iaBQgQiwhnTMSqpahRvqHpHmoxbq4KCN6m+MMOGe6tjAK+E4ZnTC+mvzfqVZ6n/4+
         PnNatlB8xc0Ip3x9YKeRJDIco9D/tzUf/FqnF+YVpAdROXYlcMJKG8qvkht+EAXs4vYt
         B5CvsgVP7zqsXfhdhbYtHFTzD9xksju2PvfmIXxO9kQZipRoUrmzwuM4PBiFnvDWnYLK
         O7SQ==
X-Gm-Message-State: AB4q+uHQJ/gnjgZUpeQQ0mukBl64Tro+RT3637GKlz+wuuUgCmnDc/mZ
	gGZSt7i3wnuPhXOPhiCz2JkFGDk2bp9GSOPSugyextTH1lSTRhMVEKkCHtRHTgDDlzzGCZN1sHU
	GMfBr+SL3Vhdo1cXrfWe9T0MBU6B9YNAi64dvlxxxQor44W6Ep6Vf0W/a4+U=
X-Gm-Gg: AZFdTZeeburK5b0hg+ULHIMfqUPfGAosZQMGd3GFZQNv1hPO9w5HS5Qbye/zhW+1Cqf
	JQCJoLFZLlcZE6FR06xMhmNcm4dILyDg/qJ+08I3+bSZVAfvnlj83non7cswDqt8A3T6B8nUacg
	N8DGY4PWxUcp4EudSJT94IAm8gp8013kO+qnFns/s9MPqoqLK0IlMRXLVcYUzHEeogSw5+t2lIA
	Dz9jgBCw7IOJtxCa0VJxl6Rh52QGneEV3IMO7EVXIKjrKD01b4z/S3JiAAxk5d0+iTnLHWiSFZT
	+kPTGdicNVAZC5lpCPe/L09eDIRZrU7XRgXb+d3kYzqRxrvKWMwOfpGvj3YUuwltHb//JtFVHxQ
	jM6EnVIQ2HewqnHp+ldNZJzfzWPi6vQzj6Eb+yE2Qyd3lmyGSlxPBNSyh7m2yEKEdB3dTvHDAUA
	hEIxcESF0K+kD2CcN+E32C/gKJ7Kxttfyeh038s5Qd7cKaI04=
X-Received: by 2002:a05:622a:1f0d:b0:55e:369e:5cd9 with SMTP id
 d75a77b69052e-5604aecf5d5mr7295381cf.16.1797488571636; Wed, 16 Dec 2026
 22:22:51 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-5-souravpanda@google.com> <sashiko-outbox-269888@kernel.org>
In-Reply-To: <sashiko-outbox-269888@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Wed, 16 Dec 2026 22:22:40 -0800
X-Gm-Features: Aa3M54pCD65sxohDSy2aTsZNrcnPU6Pl_nioGZpnpI7RCykQbdQSATJIw8LZ9YY
Message-ID: <CANruzcSP1Gi9GqJGXoNPtR9xJUznOR0gn+rnAbZbhq5mEEjbjA@mail.gmail.com>
Subject: Re: [PATCH 4/7] virtio_pmem: add VIRTIO_PMEM_F_DISCARD
To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] virtio_pmem: direct GFP_NOIO allocation in virtio_pmem_discard()
> --
>
> commit fee4db29d1a67c19d11f140c375d37b6e073cc20
> Author: Sourav Panda <souravpanda@google.com>
>
> virtio_pmem: add VIRTIO_PMEM_F_DISCARD
>
> This commit adds the VIRTIO_PMEM_F_DISCARD feature and a
> virtio_pmem_discard() callback to release backing store for physical rang=
es
> in a virtio-pmem region.
>
> > diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
> > index b99679611f5c8..1b13d68f2ca0c 100644
> > --- a/drivers/nvdimm/nd_virtio.c
> > +++ b/drivers/nvdimm/nd_virtio.c
>
> [ ... ]
>
> > @@ -282,6 +298,67 @@ static int virtio_pmem_flush(struct nd_region *nd_=
region)
>
> [ ... ]
>
> > +int virtio_pmem_discard(struct nd_region *nd_region, const struct rang=
e *ranges,
> > +                     unsigned int nr)
> > +{
> > +     struct virtio_device *vdev =3D nd_region->provider_data;
> > +     struct virtio_pmem *vpmem =3D vdev->priv;
> > +     struct virtio_pmem_discard_request *vreq;
> > +     unsigned int i, chunk;
> > +     u32 status;
> > +     int err;
> > +
> > +     for (; nr; ranges +=3D chunk, nr -=3D chunk) {
> > +             chunk =3D min(nr, vpmem->max_discard_extents);
> > +             vreq =3D kzalloc(struct_size(vreq, dreq.extents, chunk),
> > +                            GFP_NOIO);
>
> [Severity: Low]
> Can this use GFP_KERNEL instead of passing GFP_NOIO directly?
>

ack will fix in v2.

> Scoped memalloc_noio_save() and memalloc_noio_restore() are preferred ove=
r
> direct GFP_NOIO flags, as used in drivers/nvdimm/bus.c.  If no-IO reclaim
> is needed here, wrapping that scope lets kzalloc() use GFP_KERNEL.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.28=
26328-1-souravpanda@google.com?part=3D4
