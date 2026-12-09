Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796266;
	b=dP/LiKYqBVObqrgGtho+rGoAXpbBbFxKaef4NPyzbIV2vDXJHT3ERFT79aUnhozqj6Ag
	 42s3NSrCaaSQ7T9P6GTN6Vv8Qse5Q8J9SVBxOZNSyV1fDV+RBgJZ/ljrXO9IdDMeYZLmp
	 utq301qHOoHYgor4jpeR2EV5vf+5YNszv/R/K8h8nH7ALdv/OSkmgqYgyqKdDGfid0d8L
	 f7Lpd5R01nCL8hmDuT9ADQbUvPGGXjSmnUssqF6bG/k4AnYMctIOfFrU16invrMKlYQNR
	 VIfpOA6EYqu0mnNW2Cd93Gh6B/G+JdiVJ5lSsJ3D3nbFGsE1CkCdXQ6vb8+NiFlD8fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796266;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 X-DetectorID-Processed:Content-Type;
	bh=2EDh2z0aM82lMn9GpO+yXGoq4tpcnX/BzroyyQ2XT1A=;
	b=XKrqtIyBXMuTISptFi2k96fxflGuKmGZrcy3UqUsjHM0xroxWVUkqTbxfL7/Zfp3YZv6
	 XbF6ZoQ751fF5SLRJr8Bm9kVD/mwUyNP/awWAGmUlx3dmYktINerBUJQH9uL2Nv6VYuLY
	 XvNfcla1rYHBfDld0tlx5OqYjRm6ikD4iLzqtsSPDgM4WF1PSVV1rPMOP6nFSDcBmtEOV
	 PIy2LBuVXi1vJTRZl+jctotRfnpwj39RijF0MD7ImSvNXr835b2GWnRHcR4iSyO2vHt/P
	 wICww/8UmsJj4HXq9BGBPHM5FPiWTDIlCff8SnBidRes7/lkjQOVWWAbd4LTAAjYEjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F7XeWPhd;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAC4606A32F
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 06:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DAC4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F7XeWPhd
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b5e346b658so6419587b3.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 22:04:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796796265; x=1797401065;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2EDh2z0aM82lMn9GpO+yXGoq4tpcnX/BzroyyQ2XT1A=;
        b=qln0AsUz6UsOsRl/wASWOnwGOJfezL7CQg3tC7MQ4cgs40P9fLhlHFoL2/dkSeSjsV
         T9lEkZ9nnXzi6br2psf7wyoU6XgknazcfknAbTMrr7nv9cS/z4yhyWY0ktncw7YcibeI
         U3H6S/5BOY6vW9Cowf5bkyhcd0gg6FPH/KTGHLeI/0ryzKaBszKTHef6X4vLwT8v5xF8
         YXRORpITcgviHtWw+qlHKY9Ca71bgCA0rlh9qkeCj4i5hppJjziMfajUJHuJGDQSYg1m
         Wx0ekYB9ZWHx+PCY9BtLw0n17NDQAdrrpCHkB4LzpV6zSxt0Mg8TYch7f0Wg4t7S50Fi
         LWSQ==
X-Gm-Message-State: APuU4Z+eJJfhfB5tBTraMvpqdY2ERCMTqQO7dVh3SFgTlKfaLou9yfHp
	TTFFRihwlAYPLj18OhoPC4ssAQnx5nyTA1QbQ7Y88QO1TmBcIx13OxFIoPPPiDZSaMliJgcwzcC
	jJs3mp84itCYVjp7uWH+9ewOO0zq1Gce53GBX/3ZJwutPSf4eOjPmFvuefncl9X3FXp1TWRvivB
	7X9yfl4gwsqvg+q3irFPXH5Je7UZJj17mpaATvnCB3jfUMYmnL44LhoMU7jV69/SSi6HA9QHCf8
	4dveAh/SD4q1/DfEq28jg==
X-Gm-Gg: AZFdTZfSxw8gZlc8dYcH/dtMhMzS5bd7WbzOWtSx3xlpbXIJbhxVaLuD8QfR5aZuB79
	Ud7RrpiexYaQ212Uc5a7hpkfS2VRA6kjoosrxFGOvEM9bmxJhfAVpsgTRYzldLDRsCQB6qbbZ5J
	FhXGcm2FSuMuPMz/lY70FzLq6CJLkhMvmrn8AkxzdPAPnD8rD793qxwvoFgYUC1mPbp8+E7g6Mw
	Nmyz6WSrF6lGo5nLLtGp1ohxxrqpNe9ahgB5Cvy1GOwR723sUwaWmiNSykdkHXJgHovegrToh7e
	jl7490K9mmrXd2jfC9yAxQ42bTUig5jIk4WbtBq51w0a4+XvReJ12hE/Xzu+sWJtavjqvro3WHA
	k7vLGQVIlz5dwyL1PF9H6l6B3ePQ/h/eahwOBSi9NKv8PUO4laIBleNzUerTAweFETQ3b+BCLQr
	Mut4RU30GK443VNsTfTCNDIx8j0Pb+yupc1g==
X-Received: by 2002:a05:690e:480b:b0:67d:c4c2:1761 with SMTP id 956f58d0204a3-6802dbb1476mr441149d50.103.1796796262367;
        Tue, 08 Dec 2026 22:04:22 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-6802caef30dsm36854d50.24.2026.12.08.22.04.21
        for <sashiko-reviews@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 22:04:22 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso1151117eec.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 22:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796796261; x=1797401061; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2EDh2z0aM82lMn9GpO+yXGoq4tpcnX/BzroyyQ2XT1A=;
        b=F7XeWPhdxOQupp3w2dIG94WdueexktElgNRDMLjJNm9UlErS4qt2vrnAeuTw0EVcpI
         dnEzwpeWA+fFvj0rFQeegL9r9QdNQ2m0rPNX7AFWPv3YSvgZR8i3sUZ2V8XNODVCDRQG
         j/hi/uMABABYPE81bOjkHermRf6ltk9XhxMug=
X-Received: by 2002:a05:7300:a145:b0:383:b90a:3535 with SMTP id 5a478bee46e88-389bc5fd04amr2157378eec.24.1796796260514;
        Tue, 08 Dec 2026 22:04:20 -0800 (PST)
X-Received: by 2002:a05:7300:a145:b0:383:b90a:3535 with SMTP id
 5a478bee46e88-389bc5fd04amr2157334eec.24.1796796259736; Tue, 08 Dec 2026
 22:04:19 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204155249.1002019-1-siva.kallam@broadcom.com>
 <20261204155249.1002019-14-siva.kallam@broadcom.com> <sashiko-outbox-251737@kernel.org>
In-Reply-To: <sashiko-outbox-251737@kernel.org>
From: Siva Reddy Kallam <siva.kallam@broadcom.com>
Date: Wed, 9 Dec 2026 11:34:06 +0530
X-Gm-Features: Aa3M54ogALWlA_Rt-h21u1oAVHmfKaloQigSsQ8wRWvgWwS6puhBRqbHr2MaP7k
Message-ID: <CAMet4B6jv-jE+kb6odWe=PVmJxNsSBNgrJg7gVGQe7S8gAyaCQ@mail.gmail.com>
Subject: Re: [RDMA v2 13/13] RDMA/bng_re: Register with ib-core
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000e002e106622d3aee"

--000000000000e002e106622d3aee
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

We will push a new version because Sashiko flagged some valid comments.


On Sat, Dec 5, 2026 at 9:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] RDMA/bng_re: free SRQ/MR HWQ and umem while firmware may still
>   own them
> - [Medium] RDMA/bng_re: data race and aux init ordering bug on
>   auxr_dev->net
> - [Medium] RDMA/bng_re: unsynchronized sgid_tbl access between GID and
>   AH/QP verbs
> - [Low] RDMA/bng_re: commit message omits key MSI-X, probe-defer, and IB
>   changes
> --
>
> commit 85d6f95dd199607a39d018f9d7d07e658cf7ebeb
> Author: Siva Reddy Kallam <siva.kallam@broadcom.com>
>
> > RDMA/bng_re: Register with ib-core
> >
> > This patch registers with ib-core
> >
> > Signed-off-by: Siva Reddy Kallam <siva.kallam@broadcom.com>
> > Signed-off-by: Sachin Holla <sachin.holla@broadcom.com>
>
> [Severity: Low]
> Could the commit message explain the other functional changes bundled in =
this
> patch beyond registering with ib-core?  Raising BNG_RE_MIN_MSIX from 2 to=
 3,
> deferring probe when auxr_dev->net is NULL, calling ib_device_set_netdev(=
)
> and dma_set_max_seg_size(..., UINT_MAX), setting BNG_RE_FLAG_ISSUE_ROCE_S=
TATS,
> and enabling IB_USER_VERBS_CMD_POLL_CQ are all omitted from the changelog=
.
>
> > diff --git a/drivers/infiniband/hw/bng_re/bng_dev.c b/drivers/infiniban=
d/hw/bng_re/bng_dev.c
> > index d5175943db80f..7ff5286bb4463 100644
> > --- a/drivers/infiniband/hw/bng_re/bng_dev.c
> > +++ b/drivers/infiniband/hw/bng_re/bng_dev.c
>
> [ ... ]
>
> > @@ -632,6 +635,55 @@ static int bng_re_dev_init(struct bng_re_dev *rdev=
)
> >       return rc;
> >  }
> >
> > +static int bng_re_register_ib(struct bng_re_dev *rdev)
> > +{
>
> [ ... ]
>
> > +     ib_set_device_ops(ibdev, &bng_re_dev_ops);
>
> [Severity: Medium]
> Can registering bng_re_dev_ops expose an unsynchronized race on
> rdev->bng_res.sgid_tbl between GID updates and AH/QP verbs?
>
> struct bng_re_sgid_tbl has no lock, and ib-core's del_gid() calls
> bng_re_del_gid() -> bng_sp_del_sgid() while holding only table->lock with=
out
> waiting for existing sgid_attr references.  On another CPU, bng_re_create=
_ah()
> checks and re-reads sgid_tbl.hw_id[] without any lock:
>
> CPU0                                    CPU1
> bng_re_create_ah()
>   if (sgid_tbl.hw_id[idx] =3D=3D 0xFFFF)
>                                         del_gid() -> bng_re_del_gid()
>                                           bng_sp_del_sgid()
>                                             sgid_tbl.hw_id[idx] =3D 0xFFF=
F;
>   sp_ah.sgid_index =3D
>     sgid_tbl.hw_id[idx];                <-- reads 0xFFFF
>
> bng_sp_fill_mpc_qp_modify_parms() and bng_sp_query_qp() also read
> sgid_tbl.hw_id[] and sgid_tbl.tbl[].vlan_id unlocked, so concurrent GID
> deletion or slot reuse can program an invalid (0xFFFF) or wrong HW SGID
> index or VLAN ID into hardware.
>
> [ ... ]
>
> > +     return ib_register_device(ibdev, "bng_re%d", &rdev->aux_dev->pdev=
->dev);
> > +}
>
> [Severity: High]
> Can exposing the user SRQ and MR verbs here lead to a DMA use-after-free =
of
> HWQ PBL pages and user umem pages while firmware still owns them?
>
> In bng_re_create_srq(), if ib_copy_to_udata() fails (for example -EFAULT =
from
> userspace) and the rollback bng_sp_destroy_srq() fails while the device i=
s
> online (such as -EAGAIN on CMDQ exhaustion or -ETIMEDOUT), the error path
> still calls bng_re_free_hwq() and falls through to ib_umem_release(srq->u=
mem)
> even though the SRQ remains live in hardware.  This contrasts with
> bng_re_create_user_cq() and bng_re_destroy_srq(), which keep DMA memory
> pinned when destroy fails.
>
> Similarly, bng_sp_create_srq() and bng_sp_reg_mr() do not check
> bng_re_fw_may_own() before calling bng_re_free_hwq() on a posted RCFW
> timeout, and callers bng_re_create_srq(), bng_re_reg_user_mr(), and
> bng_re_reg_user_mr_dmabuf() unconditionally call ib_umem_release().  Free=
ing
> coherent PBL pages or unpinning user pages while firmware can still DMA-r=
ead
> them risks memory corruption or IOMMU faults.
>
> [ ... ]
>
> > @@ -681,6 +740,14 @@ static int bng_re_probe(struct auxiliary_device *a=
dev,
> >       struct bng_re_en_dev_info *en_info;
> >       int rc;
> >
> > +     /*
> > +      * bnge publishes the netdev only after auxiliary_device_add()
> > +      * returns, so a synchronous probe can run before it is set.
> > +      * Defer; the retry is triggered once bnge's PCI probe binds.
> > +      */
> > +     if (!aux_priv->auxr_dev->net)
> > +             return -EPROBE_DEFER;
>
> [Severity: Medium]
> Does this check introduce a data race on auxr_dev->net with
> bnge_rdma_aux_device_add()?
>
> bnge_rdma_aux_device_add() publishes the auxiliary device via
> auxiliary_device_add() under device_lock(&pdev->dev) before assigning
> bd->auxr_dev->net =3D bd->netdev with an unlocked plain store, while
> bng_re_probe() and bng_re_dev_add() read auxr_dev->net unlocked under
> device_lock(&aux_dev->dev):
>
> CPU0                                    CPU1
> bnge_rdma_aux_device_add()
>   auxiliary_device_add(aux_dev)
>                                         bng_re_probe()
>   bd->auxr_dev->net =3D bd->netdev;         if (!aux_priv->auxr_dev->net)
>                                             <-- data race
>
> This also forces an unnecessary -EPROBE_DEFER retry whenever bng_re is
> already loaded before bnge probes.  Since bnge_probe_one() already alloca=
tes
> bd->netdev via bnge_netdev_alloc() before calling bnge_rdma_aux_device_ad=
d(),
> assigning bd->auxr_dev->net =3D bd->netdev before auxiliary_device_add() =
would
> fix the root cause without the data race or deferred probe workaround.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204155249.10=
02019-1-siva.kallam@broadcom.com?part=3D13
pw-bot: cr

--000000000000e002e106622d3aee
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
fyIFUZVWSBcxHWtNNVK4Oi0mqSJut0p/SwfLg6IMaVBU9VdXgVmw35CgcX/9B1ITmih041Oz+Qyo
wTULsXik3lHJuyhYevN9h4259CoDPt+tpaykVaqa4luUmGv8k3F6aC4+fZl83ywHGVun9fBVk/GE
2hmynyIEon1w6Me72fdjaPht4V1tbZBu/76zGxBiBFc13nAKU0dYrvIGPgKN9j0HDuOVC7UhhdTq
Gw+wN3sPJk9D2VtNAzNGw0sa/eJF1wQiBy4RVYG9r0MCAwEAAaOCAdwwggHYMA4GA1UdDwEB/wQE
AwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDov
L3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5Bggr
BgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUG
A1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUF
BwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDag
NKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIwYD
VR0RBBwwGoEYc2l2YS5rYWxsYW1AYnJvYWRjb20uY29tMBMGA1UdJQQMMAoGCCsGAQUFBwMEMB8G
A1UdIwQYMBaAFAApNp5ceroPry1QLdugI4UYsKCSMB0GA1UdDgQWBBTNBMIvX7vsfxNYWor1Hxth
tmNmHzANBgkqhkiG9w0BAQsFAAOCAgEAJDoTbZO7LdV1ut7GZK90O0jIsqSEJT1CqxcFnoWsIoxV
i/YuVL61y6Pm+Twv6/qzkLprsYs7SNIf/JfosIRPSFz6S7Yuq9sGXNKpdPyCaALMbWtPQDwdNhT7
uJgZw5Rq9FQRZgAJNC9+HBtCdnzIW5GUmw040YclUNHFEKDfycJMKjSPez044QcDoN0T2mIzOM8O
Dt+sJTrC1YJ6+HI6F2H6igZUL79y9qYUz8FNshyITihg/1VBVCiMU9WRK3tNfUlLFzLBuTTr245d
xMh/e75vypL3qDSF4UG6Mpy++Plsnjfwab70KFFyCvNwB2hT1g/y8MLgslfxJl6fCyGdWqOmUB2J
QiuiqbSy8mlnucIPuGWQqqt8VBQjxKYIHdjXtkvw0uVvOHUC2QJWfGWDhMncxF5LFoaRPer4tlXJ
b5zmz9Mn+uQPQQLYUqYzs+EvX1REmGLGUuzlaNwAC20+8CVPY2EkU1mjU78+aW5Zbb2MyjQrLc6J
5IdkekEtk+xjpM992MC/aNMTpWIWhorGq8NmPXbuoUZf9MSi7WrVCaO69ro68FXPTErr/e13lJ/5
GAkwcxdTC+YVPVa/xpdHyAFW03/Oow/7fV8qjy6PAWfqEV97D2Tspc2aEFkbeuFS6UkPRy1OKjGc
/IUTSY4h9roe7Bh1ecqtofP9XL8E88sxggJXMIICUwIBATBiMFIxCzAJBgNVBAYTAkJFMRkwFwYD
VQQKExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBD
QSAyMDIzAgxoOshI0IGR+aGCCXkwDQYJYIZIAWUDBAIBBQCggccwLwYJKoZIhvcNAQkEMSIEIDQY
uwM1Btu+ibnvDPMP3NVQJJ51sJ9aTfabMJfsSy4NMBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEw
HAYJKoZIhvcNAQkFMQ8XDTI2MTIwOTA2MDQyMVowXAYJKoZIhvcNAQkPMU8wTTALBglghkgBZQME
ASowCwYJYIZIAWUDBAEWMAsGCWCGSAFlAwQBAjAKBggqhkiG9w0DBzALBgkqhkiG9w0BAQcwCwYJ
YIZIAWUDBAIBMA0GCSqGSIb3DQEBAQUABIIBAKaLqwnvCr4nwYdZhpaOXsDBSpYrFiBLrV2BYMYp
6oDgpzo8XBXlJCNNh2GvS+nj3/YOqrYdaqWSLFEh2/vlU7qa7mTZpjXBQFSAhJGzasjeWSpn57jW
Lxh9668Kzd/EzdN7dFq/ehQiWEiR+TciAxgWDGgbxTKByWW3wYnXY45hmSvTH4rUiypYSVG82cXT
3Pzy0RCyOlNp/ch/UXRHqOIiKNw2JpnoUvgdCx2c2huetblA/9eqWEhSrdZCZ0ThkUiLv4FGqadY
S0T1u+KQcdCDrzfk+ftM+D1sv+dBQDQEOJvRml87/JcxJR7CaXuDnBHIT8pXGaO8xebUwzkRzh0=
--000000000000e002e106622d3aee--
