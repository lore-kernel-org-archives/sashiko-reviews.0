Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798009783;
	b=xbma/rpru90Tt11Rp9LmXSZ8tm860sKea7RAExsdrlJPaJSveuc5KMG3T9672VijVqfR
	 sFoWFhtsj4ub/zXook+s3UeVR3mGBz2IgZkPDm2FwSB3482iyqhcdBmBirtu06A0ORu7B
	 TTR8kOj8mJ3O5pz2hhCr2mZhkh6piSTYLle97odgtYisPPOh3Mp9+rfNHVZL/64eVwnCI
	 bPT8VZ+oW2dRuprsxQ6zg0/eEhQza/m9g8o0H3psNFsgd3/oyWn+1nvXw5taZtWRE7Ek8
	 XJnOFGI1/WmY3INmca2X+ZRxN1Kvt7nl3SbJYYsqXqPWhrvVAL+Od1PfI3oZUcdZoSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/71WZIWfNNlWVeZE4TVgi2Zn0iAEhWtx8nqXAdBAbfA=;
	b=tr1Pj2r8QbVxg2fzkC15o8sxduz28MT5Dp51rIpvkFDvbMbSMVxp80nTe4g7jVyDUya5
	 3G+KSeUzNKDXklgEbzVOXD3sol3Av+MjvaiIts+npBnoIK+0sJHFBwfGBOqhgwK8MhB9T
	 iFYzgtyMEYi3zD3E5qvasGCvQDpf5dl8fMA9yB9I6pDJFvqx81nVk8RbsF0FjMtkH36gC
	 A4vV1EfW5JGGPMkPJbaseU1aDbo9N9EBHopsUaEy6VGEN6KiJhNuPI2PNCC6OJr48fGpM
	 3WP1zKSSt/wgih5+ijpfER3CQp3Q5gcfmhm5zfH7sMTQ1PgyeMC78ULZ6KG8Rz5xYGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5fa0fCC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDB8606A334
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 07:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDB8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5fa0fCC
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f71743cfafso9971115ad.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 23:09:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798009783; cv=none;
        d=google.com; s=arc-20260327;
        b=pu8KkZP9QdoGWo89UbvGX4qYL6TmSyt7uq6vsy9BYRygOzxk2PLnhijpHfGfUTh96o
         VhwL333kAtraWJXzLOzyqF3T0uHgEcDGdkzDz413TzOPOX0ZbXLcrgo/JUvVEIjx5kot
         A5/PpF81ef3dG/5gdHqkPQqDmNicL2jmwxSHDv+N6RF3OmsNhq0E965IePdiI1o4cdHi
         cVu8NJI/MmHVdEELZR+QaY2qgMkhO5Jq0nfI2RmcKJ0UtCi5ass+BLC783PqIJcpxEko
         BDqf3jgRbS9fLn1A0haTYyakpir12i9a7LZeVka6YGiCqp3nTIGumppGOXx8o0/Vy3MM
         kE5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/71WZIWfNNlWVeZE4TVgi2Zn0iAEhWtx8nqXAdBAbfA=;
        fh=5ZYa05XRiednXXB0q3EhgieQBGBq/94r62Ey9fWQmzo=;
        b=VtftEUVrhjIma9aLUOC01abhscDq2evwyzNoV0EtM1uL+06WZCGqK2AuCbkDQEQQAx
         2rcESEir6UZIIslGxHMKIum75Y9c+kxkdXhQ2wLJ5Id+VB1XfevZyhTzK/kcKtuWT5xW
         MNmKFI5zwPV6259tuTGVyQmp5Vr87QECshyeR8x6P5VjLGSpwmFP+3famg3IuZ9N0d1T
         Ku8GZVMRra4qnogzk7T3fjLwjs954okPen4/8e9f3lrrkkvu/+jTEtZQOS8pMbNTYyXQ
         gLnfOG9fuqeymDHrTojlTyHUZd0UUlfWmgO5f5ql7wVdKTFistmdDHID+4aCUzcGn6Dz
         fXVg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009783; x=1798614583; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/71WZIWfNNlWVeZE4TVgi2Zn0iAEhWtx8nqXAdBAbfA=;
        b=N5fa0fCCFArRxT56n7+NIB56ibb0e0sd0P/1qK93k7cYynXlZK8OH9q7OXv7RcYF2H
         d3oPZTDZ5CkMbXNYQ+lIrJPTHoS3bve7h3c9IBLIMUvCOxTpiEKEI3C/8nL88mp2JDNl
         yZV99szSTlh2YMKPlZF920EqCodDG3dKEC679D6ycu9iycNRdKBkWq1kFvjVInrt4kLS
         +8yTuSbFw+gROiJcjeZ594J9ZnpkVFLrPPPZjSCbc/3HbH6cr5EMLYQElNBjlFHu0eFH
         EOWP8bHa9ouCIJ/hd+tKey3wxGzGTxy0Cj8cM1y6MN7Hs+MOPjJCTDDqAt4voHGHCkBe
         ALDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009783; x=1798614583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/71WZIWfNNlWVeZE4TVgi2Zn0iAEhWtx8nqXAdBAbfA=;
        b=MrcmMfEiYw5H2OAd5nirReF/FRf1kwIgY8Iws9Ii5fwRQ3MYgBQvRCNBCxVaGziL5Y
         ayNDI+IJUKZo2UrXlp/JA9JlVclEK/h5/UgkhgdvB8YVwopHIOyxk74F6IdapCfXI5rf
         w8yD4J5mFayFwXEB94pKsBo/fHrXKWpjYYyH+0IrZhTZ6EHtXCkRBm+9CN7AzlS7Zd/D
         ULlQn5Prbf5oL13Up3GAVVzCfUIcHuA9RHDqQoZZxcPIkafc8obykaKuIXo+DXX5dsox
         0VdjTzEu8iiSlbzER350eSYrJ5CJLvMEag7uNE5uraGpaQ+rUHV3A8B2tIS1urqjPf8y
         Dodw==
X-Gm-Message-State: AB4q+uHcH/x+x2uCy4TS9pwcwOZR9UIM76RHjs49+PL6XHg3xSZGn+Zd
	W7Jeqi+3vaQi8Vl63aopTS0r8JXUPtocYSQKuBeXBxfs3RcuBQuO0dUesLIQpmLDjsKkvPlRBgO
	/eUFjljpB/B22p5gPE4a/NprTIyZu3wH2ewcc
X-Gm-Gg: AZFdTZemujgCi005Rm+bmwYFeBmbxp6n0nDHyAoA+/PkJa7K/G+eLbBAG7nhGEaeEtx
	bem1f7E0A+/NFS0ZSpoUl1nGVa7aujhbmjbkVP3OQVNCqlB94DMW7i2/9ZctEbIzyrd82KZSpTh
	7Q6l4GVbmFEIvBO0d9aC7T2Saj6jrvuGQmEFwZ5agBOcAw5EEFKjPNoLvdEYqNS/njl+kt/s+8X
	XrlqZtqUD/L5+G3oAg9mNZw9cBmSc4m2MnDEoLmtUrxyOGZd2lGAr9lc1Q5o8qj5w9DPy/Rz8EG
	9EW+9Q8PvgfBk0aoaHSvUFahj29LhBmpcAqPB3hgjKVqxA5S6RUikGkHs3M7G4XDcex8uIpqOCx
	Fagu++wn8VykSUgCGcKmcRRAKqKsQrZ4VGa+3ULy62aUHhrQdl8Fm4868
X-Received: by 2002:a17:903:1b44:b0:2f7:67dd:d4bb with SMTP id
 d9443c01a7336-2f77233b001mr43983875ad.61.1798009782625; Tue, 22 Dec 2026
 23:09:42 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223061729.4011497-1-shengjiu.wang@oss.nxp.com> <sashiko-outbox-285648@kernel.org>
In-Reply-To: <sashiko-outbox-285648@kernel.org>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Wed, 23 Dec 2026 15:09:17 +0800
X-Gm-Features: Aa3M54oMt6SPVqMngdxnrUqz5W2LC50UaX7UdAZjrPM1tYbbtMOfLPeeRKi0rrU
Message-ID: <CAA+D8AOA1+Nr7036kfvjwL0wTzkcU090JjD2bjS57m_R2efhMg@mail.gmail.com>
Subject: Re: [PATCH v2] ASoC: fsl_asrc_dma: Cancel Front-End DMA on Back-End
 prep failure
To: sashiko-reviews@lists.linux.dev
Cc: shengjiu.wang@oss.nxp.com, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 2:33=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ASoC: fsl_asrc_dma: terminate_async fails to cancel unissued
>   SDMA descriptor
> --
>
> commit 6bf15e9b56bc558b649eed3efc64caab70452ea6
> Author: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> ASoC: fsl_asrc_dma: Cancel Front-End DMA on Back-End prep failure
>
> This commit terminates the Front-End DMA channel asynchronously and clear=
s
> its descriptor pointer when Back-End cyclic DMA preparation fails in
> fsl_asrc_dma_prepare_and_submit().
>
> > diff --git a/sound/soc/fsl/fsl_asrc_dma.c b/sound/soc/fsl/fsl_asrc_dma.=
c
> > index 6e53f4c5af28a..a562b6901dd41 100644
> > --- a/sound/soc/fsl/fsl_asrc_dma.c
> > +++ b/sound/soc/fsl/fsl_asrc_dma.c
> > @@ -85,6 +85,8 @@ static int fsl_asrc_dma_prepare_and_submit(struct snd=
_pcm_substream *substream,
> >                       pair->dma_chan[dir], 0xffff, 64, 64, DMA_DEV_TO_D=
EV, 0);
> >       if (!pair->desc[dir]) {
> >               dev_err(dev, "failed to prepare slave DMA for Back-End\n"=
);
> > +             dmaengine_terminate_async(pair->dma_chan[!dir]);
> > +             pair->desc[!dir] =3D NULL;
> >               return -ENOMEM;
> >       }
>
> [Severity: High]
> Does dmaengine_terminate_async() actually cancel the unissued Front-End
> descriptor on imx-sdma?
>
> At this point pair->desc[!dir] has been queued onto sdmac->vc.desc_submit=
ted
> by dmaengine_submit(), but dma_async_issue_pending() has not run yet, so
> sdmac->desc is still NULL.  In imx-sdma, draining the virtual channel is
> skipped when sdmac->desc is NULL:
>
> drivers/dma/imx-sdma.c:sdma_terminate_all() {
>     ...
>         if (sdmac->desc) {
>                 vchan_terminate_vdesc(&sdmac->desc->vd);
>                 ...
>                 vchan_get_all_descriptors(&sdmac->vc, &sdmac->terminated)=
;
>                 sdmac->desc =3D NULL;
>                 schedule_work(&sdmac->terminate_worker);
>         }
>     ...
> }
>
> Because sdma_terminate_all() leaves the descriptor queued, a subsequent s=
tart
> still issues the stale Front-End descriptor ahead of the new one.
>
> If the stream is closed instead, sdma_free_chan_resources() relies on
> sdma_terminate_all(), leaking the descriptor on the channel.  When a late=
r
> client starts that channel, fsl_asrc_dma_complete() runs with the closed
> substream, causing a NULL pointer dereference or use-after-free.
>
> Preparing both descriptors before calling dmaengine_submit() on either wo=
uld
> avoid queueing the Front-End descriptor when Back-End preparation fails,
> though sdma_terminate_all() also needs to drain virtual channel descripto=
rs
> when sdmac->desc is NULL.
>

This ASRC patch depends on patches 1/3 and 2/3 of the following series:
https://lore.kernel.org/all/20261215101838.3028132-1-shengjiu.wang@oss.nxp.=
com/

They add the virt-dma helper and make SDMA cancel submitted
descriptors on an idle
channel. The SDMA board validation included these prerequisites.

Best regards
Shengjiu Wang

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223061729.40=
11497-1-shengjiu.wang@oss.nxp.com?part=3D1
>
