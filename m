Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798103859;
	b=XkV1gBFX8oNH4gBKSJAzMrIynQDCM1MJfCjaGuA7g/jx8Vgvz4w5yTfVR7bsppqGQXIf
	 bU1D/XeSCVuG5mEgDWLZfZN5Sa4iQsl2YVmxmpF9mqm8EIHOjFBkqf1odIqXJ/TV+Ow9o
	 n9+2fVmYNlj/HEXV//nccPbX7pRkz+2FNs8L4Hkq7ceP5wJmTav1A9d3tHXlbgQkZ2NMX
	 RGuO6edxUUUATH2LzFR1WpFEiAbc9XmtoMYrlR1ujG2pxRfipjSqYULU5c1nSrGive0gj
	 vLun9ySxGY+Aze8SdcXy0siAcFmeXBxW2CqcdJkredj43/uluA3kymM7uFq6qZvappQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pEmHbt1IA8EXR7gdcEu/66YPg74siw4q+fUjQOk8Ewc=;
	b=fyw+9bFHHHqh4cLxbCuXxTHre6tXJOkCWkO5FlQt/iapnT/9cbWk8+IHlBUiE9Ki3fHf
	 pLWHAepz2AtTfC53GasbYvUygJ24c3xZrL5xq9fR+4921Qxw+xX8rbCFrxGaOypA6zOP0
	 pNouvzh3RkrtjWicnLRQZP6BWhSWcyYPzKyIeFs9r1kYmxmV/ahp00lXJT6SGHQRVZaGv
	 U7rvEy4tYNj2U43HB67ssfN3WrMUfRNcyEx8Vrq7mPKi8p2ns08qFewAwlT8ndjOw9EoZ
	 QjRpdzZL9ORJI7bu1MQC9LuwAdP31ag/E0rHgrak3vfZNI/OMPtSyGxBkWqh48IiOwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIbjkZfQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85187606A31F
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 09:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85187606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xIbjkZfQ
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9264e17585dso18309186d6.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 01:17:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798103858; cv=none;
        d=google.com; s=arc-20260327;
        b=HklLT49JAcleH0gVz6vBWETaapa2oNs9+jwdjhrPwbgDMDulM7xrJiEeaCoWPxGEJV
         edM7m0ZUv7EiZsIdW7H0Kmvx8UTOb00Xg9v6pAEf3AWVvr/Z+RLmVtj1Fb0bCGQNzohx
         E3Yrb0ILQOQYi/KMkr7fzWpUBr/82vFiTGsppehsLwiWmLRpriXgeYYMV5HLz/FD6JsY
         OQhRGufMrNg3U6WKPLr12pYKZYxokMxJCNWPMU1rD5vsQamFjFc4cg4BlKqytTS8l/52
         A/hSaDfvN3CBuhmYGt6WcSW+6KaL4NBGkQAcUScee0L2VEmyp3hjgFASI+8DIqMyBqx1
         vYQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pEmHbt1IA8EXR7gdcEu/66YPg74siw4q+fUjQOk8Ewc=;
        fh=SKlRGCwKdtdyEF8Kb5l+vwcMyvzCcNyahRdpojZj6w8=;
        b=YdWoc9tw/RxydH4rp5FMiEp7mD321Whlmh4JgnYXQVzcmIXCk3Znb7YLsm+ya2304u
         hmyzzvJiShfQs5kLoNyzITAhttN/lBnaNEtEUZLY8ImjP2Oi03cYGEjq0ey+2R9ML5/6
         VocxGjIAgSB/NHr+MBGESDj323kulUr/8dRMaAV5D1K+c8/WjNGjjhGKDeo2jF9nRc3J
         bSmMJh/BsURukeklBQQWGIicxW4a7J9YLNN4uIOYE3biJyYzv1qvJq7dlEUdxgqXbX8R
         8KBtPcrBlvDl2/aa+MaTG6FSzjg9xT2LRDkWRJZ18fMYxXQmw2WmUb5tqFWTf//jm+L8
         1XRQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798103858; x=1798708658; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pEmHbt1IA8EXR7gdcEu/66YPg74siw4q+fUjQOk8Ewc=;
        b=xIbjkZfQrBQpXkDvww5hjj9PpP/siRdKXi7KkqaHNH7o9+7thwlob/Cw84DBUf9/mq
         2CPcu0nDF8Pj28ob24EPvAhucOZ4SKDuJMaenh8hrunyRpuycKn9td4HEXyT3MC4Y0nW
         AnJ0vGxAphwGot6ooERPnLQW3izjuF3iMJCy5WOVDdNRaoXZGTrzmHUbo8sXsw9VcFOu
         /r2G7cVgIWGPtd4hMV1YfnqCTqAx7XBrc7wKwu+YUYia5GrCYg9xlKBT218E7XEk5gia
         E46v2sA+3t26n0nn7L0Ll1FQ7oSnCBydiZl6LyScW3oM/Bs+lC8TS12WxHG+RiviTQMw
         9N1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103858; x=1798708658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pEmHbt1IA8EXR7gdcEu/66YPg74siw4q+fUjQOk8Ewc=;
        b=vnOb1xXpIPx0s3zGp8AkwPDUFJIEs+S629+vzdH5wxNsjU8BAHgzKAlE7IpKv3Psk/
         AomJfutvliQVHqtWlmBanl+I7rppAKXhE8T/An21o5jDTtwX+o2UkOAGDSuM6DcnUqqN
         8dQ0kK+BbPr17WsMQ3xM5V/2cFpGip6qI0rtBOL+i/O6JXEWR1ElUBBXaB9rfQEHe3/O
         OkpZcCkJYwJ0WN6pz2KBcwoi+t0KmQOLJxYfVviGikfqsRl3NPQjrMAQyU3Ssw836oMq
         hAZlR2dUKWu/ikCmFFzX3KByvgiKdnNdQitfOnZwsHBXltYXiIxvsJKBK+k7fu1OMNhU
         431Q==
X-Gm-Message-State: AB4q+uHF5QCdbGUemymzzO+HGgE+Eb00qfF/iRZ5ZbriXQFbRZuwQs0z
	X5zYONiEpBvcgktv5X1F0u/OOxgxaG/kKft/u/cX1UBu134xyuKEr9uD36NmyBHc3uD7dcbcoKe
	IsXoGogqQz60ycnKISqJa2TeUycNx4XRP2Syi
X-Gm-Gg: AZFdTZf7CynqtvM/7bxGHXnjvoMQMyy43AYCIQHIWyzqBWgAsDRSG0Pate1aP6nKVCV
	nZyH7Gg5qo3Pj5JNklQVfbpeJz4y+4+p6DiKWqVW1FoB75N6eU8BcOInbs20fqJbes7aSP6qE3S
	LGdne/2tLr5xvwNG/zO4uGzknpaSlUy8ZTQ8332fKxnxy59z1HPln4KT4KuzlA72B/N1dEBc7Sn
	NS39owlKMyZUlCU5FzXidN4ev6HE0Rjfn40dVJKGI5+JypsftC6jy7KLIqrP380rRxY4Ndac54y
	AhS3y9gHfmISB+l6wSDLYB8/qBGZ4c+slz/VDJq0D7arZrIP/YM4oSyC8j7KebKGCyM6pGIumkB
	SirJGDrFs/MNRK9Btg5p2BOgpBcVavkQPV6O1nMDpChAqo6RGKSbeqtxfOSXi
X-Received: by 2002:a05:6214:dce:b0:924:79c8:8bfa with SMTP id
 6a1803df08f44-9249fc2e883mr145494776d6.3.1798103858319; Thu, 24 Dec 2026
 01:17:38 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210091813.2572606-1-a0282524688@gmail.com>
 <20261210091813.2572606-12-a0282524688@gmail.com> <sashiko-outbox-260697@kernel.org>
In-Reply-To: <sashiko-outbox-260697@kernel.org>
From: Ming Yu <a0282524688@gmail.com>
Date: Thu, 24 Dec 2026 17:17:26 +0800
X-Gm-Features: Aa3M54rncWyMSYUs-iqnA3-FF5saSsqL5wFACZhj6Cee1qIM9Zk7U1AtVPtFYP8
Message-ID: <CAOoeyxXk970Nyg_+QDiOBOkZhx3SWS9rU0kjpHEk4cmW6xtx4g@mail.gmail.com>
Subject: Re: [PATCH v11 11/13] mfd: nct6694: Introduce regmap-based transport abstraction
To: sashiko-reviews@lists.linux.dev
Cc: mfd@lists.linux.dev, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8810=E6=97=A5=E9=
=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:38=E5=AF=AB=E9=81=93=EF=BC=9A
>
> > +static const struct regmap_config nct6694_usb_regmap_config =3D {
> > +     .reg_bits =3D 32,
> > +     .val_bits =3D 8,
> > +};
>
> [Severity: Low]
> Can reading the regmap debugfs registers file send a malformed USB comman=
d
> for NCT6694_HWMON_CONTROL?
>
> With max_register, readable_reg, and rd_table unset in
> nct6694_usb_regmap_config, regmap_readable(map, 0) returns true and
> regmap_debugfs_init() creates the registers debugfs file.  Reading it cal=
ls
> regmap_read(map, 0, &val), which passes reg =3D 0 (hctrl =3D 0, mod =3D 0=
,
> offset =3D 0) and val_size =3D 1 into nct6694_usb_regmap_read().
>
> Because nct6694_usb_regmap_read() only checks for NCT6694_HCTRL_SET, it
> falls through to nct6694_usb_read_msg(), which overwrites hctrl with
> NCT6694_HCTRL_GET and issues a 1-byte GET for NCT6694_HWMON_CONTROL.  Tha=
t
> command expects a 64-byte payload, so a root debugfs read can trigger a U=
SB
> bulk-IN overflow or stall other sub-device I/O for NCT6694_URB_TIMEOUT
> under the regmap mutex.
>
> Validating that hctrl is NCT6694_HCTRL_GET or NCT6694_HCTRL_SET in
> nct6694_usb_regmap_read(), or providing a readable_reg callback that
> rejects register 0, would prevent this.
>

Will fix in v12 with a readable_reg callback that only accepts GET and
SET registers.

> [ ... ]
>
> > @@ -329,9 +352,12 @@ static int nct6694_usb_probe(struct usb_interface =
*iface,
> >       ddata->dev =3D dev;
> >       usb_data->usb_dev =3D usb_dev;
> >
> > -     ret =3D devm_mutex_init(dev, &usb_data->access_lock);
> > -     if (ret)
> > +     ddata->regmap =3D devm_regmap_init(dev, &nct6694_usb_regmap_bus, =
ddata,
> > +                                      &nct6694_usb_regmap_config);
> > +     if (IS_ERR(ddata->regmap)) {
> > +             ret =3D PTR_ERR(ddata->regmap);
> >               goto err_free_urb;
> > +     }
>
> [Severity: Low]
> Can devm_regmap_init() allow USB I/O to be submitted after
> nct6694_usb_disconnect() returns?
>
> Because the regmap is devm-managed, regmap_exit() and
> debugfs_remove_recursive() do not run until device_unbind_cleanup() after
> usb_unbind_interface() returns.  During a software unbind,
> usb_unbind_interface() re-enables altsetting 0 endpoints before devres
> teardown runs:
>
> CPU0                                CPU1
> usb_unbind_interface()
>   nct6694_usb_disconnect()
>   usb_enable_interface(..., false)
>                                     regmap_map_read_file()
>                                       regmap_read(map, 0, &val)
>                                         nct6694_usb_regmap_read()
>                                           usb_bulk_msg() <-- live URB
> device_unbind_cleanup()
>   devres_release_all()
>     regmap_exit()
>       debugfs_remove_recursive()
>
> A concurrent debugfs read in that window submits live bulk URBs after
> disconnect() has returned, violating the USB disconnect contract and
> stalling debugfs_remove_recursive() under the device locks for up to thre=
e
> NCT6694_URB_TIMEOUT intervals.
>
> Allocating the regmap with regmap_init() and calling regmap_exit() in
> nct6694_usb_disconnect() would drain any regmap debugfs I/O before
> disconnect() returns.
>

With the readable_reg fix above, no regmap debugfs file reaches the
bus, and the MFD children are removed at the start of disconnect().
No change is planned.

...
> > +static inline int nct6694_write_read_msg(struct nct6694 *ddata,
> > +                                      const struct nct6694_cmd_header =
*cmd_hd,
> > +                                      void *buf)
> > +{
> > +     return regmap_bulk_read(ddata->regmap,
> > +                             nct6694_cmd_to_reg(cmd_hd, NCT6694_HCTRL_=
SET),
> > +                             buf, le16_to_cpu(cmd_hd->len));
> >  }
>
> [Severity: Medium]
> Does using regmap_bulk_write() and regmap_bulk_read() without
> .gather_write on nct6694_usb_regmap_bus add unnecessary heap allocations,
> copies, and per-byte indirect calls to every transfer?
>
> With val_bits =3D 8, regmap_bulk_write() duplicates the payload via
> kmemdup_array() and loops val_count times calling
> map->format.parse_inplace() (regmap_parse_inplace_noop()) before calling
> regmap_raw_write().  Because nct6694_usb_regmap_bus does not implement
> .gather_write, _regmap_raw_write_impl() then allocates a second buffer wi=
th
> kzalloc() to linearise the 4-byte register header and payload, only for
> nct6694_usb_regmap_write() to split them apart again.
>
> Every write now performs two GFP_KERNEL allocations (introducing a new
> -ENOMEM failure path on writes such as GPIO IRQ clearing and watchdog
> pings) and two extra full-payload copies, while every read and write runs
> val_count no-op indirect calls (72 per CAN-FD frame, 144 per I2C message)=
.
>
> Using regmap_raw_write() and regmap_raw_read() here and implementing
> .gather_write on nct6694_usb_regmap_bus (while retaining .write) would
> eliminate both allocations, both redundant copies, and the per-byte loops=
.
>

Will fix in v12.
