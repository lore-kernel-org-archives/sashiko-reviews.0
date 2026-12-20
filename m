Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797775620;
	b=4oHIoJRiXmN1aUR63a96KMRpsub+xxp6bpnwyRuYj5LDIXgFghigJDk7/bGTaoqScz1C
	 qeEMDMidQ43PNrFLygfdoHYZHmbtjy/HD02mhyLj29lmoWbhAudYK8zYhoy1B31pg2svU
	 UbAKKrN5ua89hA029h8cwJNA2toDWhlg0t6sSgTptZTOwWmrZwXiJOG7aoOjN27tg/j07
	 ce677B73FsDSRnPgtlh73UYP84cdVUegfiDH74UWdOwYqzImsFsA4s/14UVUQfbmGMUeQ
	 DqM+PNyUyaMoAKv1hyZ1Q9LlkVfoExEOYQT2wO4/Olp6cnftlKh5+ApHkkcDbQydRdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
	b=O7diDSPBYlmpw3XDTSsJWUowL80bQTwUYkreV0ixnJDzGxU6SD/aef4ai6zM149I1IUO
	 lWWbg2vHF6KlnWKFHHu1fBWyINZl630I1wIWKSgT3u1tzchVMNve187YTZCabOUWaF2+e
	 3/4WLpp3kxvnToY12exO+z0LKajc+xDjAEoq4x6cxD1C8rqqhmoYha9/LEGkkXCLeAb9A
	 cKKwr7zfjtX6SGirySEE26bj6Zp+1PWBK+JxMzRnrRX6L8dwek+GVljcRaKZR8oo3LKlH
	 uS/UDyv7S7wQCLmAMbzgSp+GUXIt7NNauF7Bm6c3dZZc7fYGAEV2OXCVst5Hfj5M/Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MYnkJ/4F";
	arc=fail smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FEC7606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 14:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FEC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYnkJ/4F
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55e717f7c9fso38510181cf.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 06:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775619; cv=none;
        d=google.com; s=arc-20260327;
        b=hiqEqw9OSosJ+7wDnxIlo3AlPd6XIBEoVICqNzJR/dC2tDeC8qvnbjpQMSf/fnS19K
         1yzfQA4rYRWejb8BFPl658Dy51JbeMo2vOzCB7Ac4e2NVixDX/padmESTLszLVxu90mX
         IYXgxkc9Ex6QqvkVtmExBoVOFJP8PxKN8bYTdlRm0JRyTm/yZnxyc4LziYFdIEUGIveE
         0/JPVHKLmG4WAhUFsgTq9hWmn4HoVcLOwAQtqts+2tlNCltNi/kWbksu2OgRNcyK87M4
         6BgFet+eqk51lVRUrENC4zCztc8nypaLStqmRfAD4JHTjV6pRISN8Zq6ptQCDRIXQjx3
         QcPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        fh=ZC+KbKma2TxkxCHog13gToQJR1rHYsGDzphSj6nicNw=;
        b=hUX5wnWi1WAJxnVDwxICGrDJd9/uVGqeW2au2PAHu2q0nyEWu3kKWG5LVfFsuZQXQl
         cHiuUWD7u8aRP8ueL++WL9hwOS4gKbejyGuEcYBVT8aHsJE2QZ+Vgu5Z/Pk7TjxmZmt8
         B9vKs1ngkYT4xS9Zk4hV1R9bgF189fw58LoXA1nQb1vm8wVia6Mr9lBcU9vElSYU2/Zf
         Abaex+6wvbdq3nKaz6AUW3QkUok7CscKkRzOpafqViUmA3vA9JMpId+HL0tsSkxoFyuj
         1snA9VHDKwasSF0Tiw74MpRlQJPXyX8R6Pzrne44+PVwa3EKersV8HymNQq60McHd37+
         04jA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775619; x=1798380419; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        b=MYnkJ/4FaW+q1Nxirx3RqaKqsSu4I+D6O6zBw483OITBsghyqRk6RgOwBk95wgUTKe
         m6/X6nKVHo78YoI8/oQitXlmL8evMad8qrrFRr9X6KGHwJyTVNg/upTs7EsflcJn7nu2
         iutxuXuO+JFRaheIFEpsttlMmFulcloxy6xEO3LU1GAmT0GZOGY99i9+3zRGHIOZc6HB
         9sTXlFeFE1mLl60cT7IDBL/YA3jqSe8ZJFAgxAYmtEpWHcJ0Wr6zK3QXsxP9r41G26GO
         1aUHhZihDDRGCzOPk2AA7gOGNsHxaf+V/EMD4Gi5KOrYHBhCTLRXtjCY+MqqXncewPja
         1rAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775619; x=1798380419;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        b=JEUBRw1MrcKg0JDXsN23lGyZvfqdAsQa2b35VI5tS/msI5/HPyGgpQhdcBLfIVGTtz
         L8DwKT5sIcRLy3+llPv+AqZLc710xuFaknXlmzhXXn3QmtxgTx+Y8yUcAxOC0oPPS5SX
         +gOXKOQMCbnRKuiG2DNxBhfHvej9ItP7sXQbkEOQyQlhtSksNZ97dT+tZAHGHQ11GzUD
         nvzUXOamxQOd1SO9Ajfp72Cz/ULcmaORDJ+yaG6nsCST174rmfngK6Y/r06BN34cBhGt
         JGFh6rPbxWbxcfS6R3X56eoRnB3kU7UpZHiO4qT6oQQnsu3a9V4u4H5VqRlGSiM8XEOa
         bkXQ==
X-Gm-Message-State: AB4q+uEYLAj0wetLh4Zcq+SGupTiUG4rdguUGGZpZzSHjMgksSHGUqXM
	AtTCvFFDzCiWcoB0ddK38NO4o/78cqWdPqhlNST3uA+5rJU4+Iypc5/z9Iyy7nwZnQlZ/0NDHLB
	hGvI1/jCU7QsdOX/jO5dZPdk/Wh1w3tzd+tVXYo4=
X-Gm-Gg: AZFdTZdQAZEOlju6oksjCg6e3nnlgfWkAGivI7LKpdObqnT5onJIZBLh87jh8mHaWmM
	R5ZyqYfDVkZDHNADnV/3WtrfYY2DjYMJwfqPNLZYBDbYAm/H1SEZR97ZXJSMFUJW2chZBCaiLKT
	9QMY4Z5mjfVIUQ5E6Vs5nDAnk9uuZxiQ2ZnZWrg8td/XP6ekGw5OTcAUGtTBGr21HRMMjsSDFxZ
	U/pOvDZsyNf1FuS+PtsaCxsQrbGXSXMHcViOlgqn3NX8dEQb56jiSyTbg3V+kfIK12nfeX8A2C0
	dGb0h2fJ/KJuoSWWTf8MBWgSNBqJdeOXa5nxRhUT9C5E4so+cliBnOk5OFpR+UuPi4dvZJQydxn
	lqmz/15q9T4d8GYrIt5NBb23AkZq/oncEqhq4PV7c4SQ3/3sVr5E78x72pgFpqh/t5BDxtcqgsT
	hLHVVehFcaJ7wPKOU=
X-Received: by 2002:a05:622a:34b:b0:560:74bc:e97b with SMTP id
 d75a77b69052e-560750aac3emr43156441cf.70.1797775619311; Sun, 20 Dec 2026
 06:06:59 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-9-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278632@kernel.org>
In-Reply-To: <sashiko-outbox-278632@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:06:48 +0000
X-Gm-Features: Aa3M54oV95RqGAQ-45rpnKE7J8p6NRWXv1gOALH5fLfh-5TLyZGFqDPUVFrKrsw
Message-ID: <CADT+UeCjjk244aGHuE09VyQRoFgMDMB-vH22j43_bwEK3L4YqQ@mail.gmail.com>
Subject: Re: [PATCH v2 9/9] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:21=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] arm64: dts: renesas: undocumented RZ/T2N root compatibles in
>   renesas.yaml
> - [Low] arm64: dts: renesas: undocumented r9a07g076-rsci compatible on
>   sci1

These are documented. First one is queued for renesas-soc tree for 7.6

The later one send to serial subsystem and is under review.

Cheers,
Biju
