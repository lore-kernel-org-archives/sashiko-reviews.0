Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797192067;
	b=0ij01pMh1gkUUltBPCE7Fl6REdG6bZ4RhXOUqtDvR+CkrZFjrT+3Whlm+ukimRRcIL/p
	 wL/tlSt/vZZlnyG3XaFabV7oHtATdNr0pllrIN8SEgWBX3dxMZ7drCsd3aFgKgnHWElSE
	 KzRpL3QCxJtpi4q9HHwTl4//HdyiKIEv31odGDgGE9ziuqvWaQMMb4/WC3H77YAr+s2SY
	 sjsD5zfdZDUocd8fzAl7zmBR6xSzfXzZo2MXsuIQSX8Y0u7NmEKspfhqqjnCMpYO38BR3
	 vuOg3us2WQus+wDCnAOk4D2rbGYPCglhxI1Pzg3b+1smYQHjYuHfWD6CntjMjkXNwdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192067;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=eWtc8S0oMn5ZWmqx5Zc3fcv8T7YVyDjmS0BVku1sRX8=;
	b=mUPk4AX92mEnLo53ZcJJBmqG9XpUhJsW0AtRee0F54s05m6nGFMIJgQvkFwjff/Mh0bu
	 14dOBMzY7aVDsTAxjj0J3LWXylOfwktnXZ9GlvLaTadUXmCdPERdKJ0uStaCYO6qlKPoq
	 xA/ND8ISPKRG2QkvIpuiw20zablt1AGt0Z3YPytRtxWN0tUMVHcEuPq475ipALx1yuAMU
	 B+mBkxZ+vtHBdSqL+21iOdCyfbQnd/HQJkYLLvvMnOdUkPuNU/qDvtnNMnWH5k9+SuH+Q
	 caqGHxfnPSiA7YulPYzudLkexWRCR2v49Dyz7KFbISyQRNLFzsiwo/LSk/JDHUS4/bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uRcEmLrn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.3
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012003.outbound.protection.outlook.com [52.101.48.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CC9606A31D
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 20:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23CC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uRcEmLrn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mtRc2A2lgzDSZDb1wbkTF0werRhcYyAQW4mIDxYpZ9UnaI4z2SerE7M145A182lp3W6PA68RQ/XxqWIIaWVuq16QrwUhIXrk8JJZm+ot1dbMgYRp6URxwniU0SL8l9u8tX3x/ncqyQal6FhDb/IdHS+TMeQPqaJ7CTs5giGmf9TBWY+m6h4h6mI8y9P3QdB6ukw7x1LDV3TL7MBqgQKlmn5LmgsgYHsKnyUkx3A40S4FcdyO4KGZ3l7X5XhU7EPDH5+qfZ5nWErICtSN0CbwY8MNsEIVvK9i2i2k1ZK2xItzCEtS9PozfP3LFtiOhdJ350HEtJoG3rmRLpzVeqtWog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eWtc8S0oMn5ZWmqx5Zc3fcv8T7YVyDjmS0BVku1sRX8=;
 b=jUdzc3E5NnAh3V1kgduII7mt0S4HldyPtfDbbqtxfoqhgnef/K3jNEY3nn4zcDeiGZmULLKgR+nwL2P/0edSYYdQyDE/PFA9r/3ACWuEf4Jtlx3I8PMPZvcdIn4Mb1CEYWi+MxeXuB3SzJlWQIgLOG+73FYHV7ateg5oUqFKOdhRyRb6s4gYEYZ/HFSA147yDJUlKrXoebEhXHWPondTp3otfGH2ee1y7CW7yrehopPCazpJoKRVainLfZVRDk9Q8dMQ9MFwMSvNN0bGKq/eiC8EfmWNa0vdiAGLm0TN766sIa3HfzcJ8U31+sou7f5xanGncXvcRf4XQlYWqpRifQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eWtc8S0oMn5ZWmqx5Zc3fcv8T7YVyDjmS0BVku1sRX8=;
 b=uRcEmLrnSrlSFkkf0KXZmTJP1thWlWBRouUXBo9090lhwAuZdAdX2+pmTT4fwV4FoAjc3nauTm/Z2tO0k0NW/V1HfonQOs1+KUzUgCqeCbhO2bIx2Ucmw+cxcq959swEnTB5WEG5mgdvvN/KKvIb81Llp3NCZ35jIeYWoJcH8wY=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by BN7PPFFF39339DD.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6eb) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 20:01:04 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 20:01:04 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v4 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
Thread-Topic: [PATCH v4 5/9] drm/amdgpu: add ring ib_begin/ib_end callbacks
Thread-Index: AQHdiZ31exkAFkRPrESzX1lRMEf+dLda9weAgABh6qA=
Date: Sun, 13 Dec 2026 20:01:04 +0000
Message-ID:
 <MN0PR12MB5978BA238424F6D5E4539D7C95512@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-6-ruijing.dong@amd.com>
 <sashiko-outbox-266807@kernel.org>
In-Reply-To: <sashiko-outbox-266807@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-13T19:13:51.0000000Z;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General
 v26;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|BN7PPFFF39339DD:EE_
x-ms-office365-filtering-correlation-id: c7f432c5-7faa-4af9-3a46-08df5953d18a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|5023799004|56012099006|11063799006|4143699003|261009223027099003|6133799003|38070700021|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 3HA3e6s+YhSNTs81UkM8J+ComPJLUbpJtxKDfbSAD7++f8NrUepIHJhlNWRgWYapqPogCqW/lES+M0Md7NjGgf4BLxPySCX7WsCsk2E77CUAivmQ30u0UtlqstUGgnRVP6q0I/rOwn2pA/rw67rYjN0Cge2Oio/ZsUsVfqWtiY81cpvg4YdSBc/lH1EEviy3/Y2EiHxIcHVCFR/l9NcaWyQBeqLGeaSvj4gG0mYbp0Sefykjl341aHf63ey7RWs7AIvGA9vu4y8CDJ2yKvrQZ7poTrhsBVu5qOGoLtw3vN6ox+19Lncvki6tU1OPssjNq1waDq7efIJ8dDtOV/KZBaUvxMA4w+i0YrFTKB5cJaaSxVI3PQdNG1WAh7LPW5Zf2CdZ1zJQ1w/VGn/QJbD9M/kB6HncGEwUVYSe9IKYRu8bhmqqt+Djy4vBFdNBiuOzCDc3Ii4+HAN7DscOq7ySrA/t9tQNNHnrojq93TC0CPU5jDTqj3WbJEpZpNAFtT30zwozH8TJFnZUk0TRNxTur6IthfmRjSCDjoay/CCho8m9SnpPsecrCZx3gSKR7xFJfU3x4FE5b+BKbIpQuCg7l1AiPWpLldsSdOyq2OyM6U6Em1933aAPtfUud0E9r5VHDRLg4/sou4t6C2b5pDL3Bqu/ku+/SmqVGRCoWDwouS8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5978.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?ihGFA3eL1uvnFW03tTG7tBTtfGT0V1FGMeULftLayieGr38S/urxFMTjnjkc?=
 =?us-ascii?Q?7ViYawBAiwEHZpCRnM/yJPBZl9BUfEFhtjB/frhvvaZKjzgLmRssyORKMDoz?=
 =?us-ascii?Q?Q13eux56+Sym1MLzNRhK+5ItjmNrZb1b7gx6cHh9SoRyFF58NxwpiaGf/uGe?=
 =?us-ascii?Q?jpGXWk+Q4jkiCdwX3HJ8bnccjjQH6nLUtyQU8KObQHFMNibrCzL9xBS0cKFq?=
 =?us-ascii?Q?/p9JBPzg4TYL2zY2HWPF78Nf7pbRv0XilqagRoMQlVL5kSo98sGi00mGcvL5?=
 =?us-ascii?Q?yAlI0AbE/aNqEk3nyHLFcDCMZDmdgJqVLv334SPj9EMuG0G85GXuNSo0LK5n?=
 =?us-ascii?Q?7NUnTSx44YsTzCcfmdp55hrylx2GV2A0iIZAk2UhEu0yqgAHBfe+OIUNB0gD?=
 =?us-ascii?Q?acTxdbdT3EY3LsWZ0E9hLSACgdvz5h9n/1Bbppy8d9ECv/6lJzCamF2+rDZs?=
 =?us-ascii?Q?VCRj5zM6rUYo/Dt7FPgRUxyUCoGGLq98Ao+jumK8IF6+d6mzW4A0GiT8R1rg?=
 =?us-ascii?Q?KLp3eKe1VJrd2/FRJWQjfmFjwAtOHVNiN9cP0/H/CJ7Q37ou8WvgHiQ0xsFX?=
 =?us-ascii?Q?7918GB4VAkTEQMt/3ruB0RA48sIr1iPqUTkLMDDSgrXFaVmJSSk4yvCfQ6AD?=
 =?us-ascii?Q?EACMJ4gkkyujlUfcZVUxTlla8Wq4l2bZpPeJqdBjInKWQeUSFfNmXDWsQO9R?=
 =?us-ascii?Q?MpV1hdFVNcpidnPWwC78GugpxgcPLIiyyMK6uwufVUOTNW5mINV+SKpBfxqV?=
 =?us-ascii?Q?wlmL0BI8589g45L/zgukH+DTSF+dKA1scZshyhsPxwRiOdsvBoBRlL8D3Vg9?=
 =?us-ascii?Q?aHegFsJ/lEYuuxb3vicZtiFFmhJEcohqJKUN5T7xhWm1KNcXK6hm7zQ2YuDB?=
 =?us-ascii?Q?LqO5rCdR3B1TyoGTmgspwLV92pgaBHcJBedo2BoY0O6gOqttpzdO73IUiG2U?=
 =?us-ascii?Q?odBKs0Vsq+wUzqZZmatBoJzqE4qBrfOp9TZjbzuSvNSS+ueYrSfjhR8uHWUb?=
 =?us-ascii?Q?XsUocLQhQ8CkBiMOfiWvPp8L49rsoQ+jr0yusfdskAuGsQWqTifvppCnI/jQ?=
 =?us-ascii?Q?irJRBIqClFUqs/gvlwntnYhlz0LOm8MMzEvO5cWcCLcXjOtUcn5hNk4GHUQf?=
 =?us-ascii?Q?YiQnrlCdSPOSJ+ktiupmGsY84sNIdy9mRapZbU9OdMFTRk1qZoPuzZVkxGo/?=
 =?us-ascii?Q?W6HuNTvvxDDBnFDBhzMUGakCvl7ClnBLo2rog3ThgECJyhs8mrrrWyraug4w?=
 =?us-ascii?Q?ctYs0MY7QayJyxOX9QmvcTwwnY95Q+8USv3wMnrwMgTy2Nh1Tr33NoB2QwzR?=
 =?us-ascii?Q?HLxInWiFb09JDOqgbh87sBh7vxJUz01OfQAif8eYf38Z86XoTnRO5tWcQOe4?=
 =?us-ascii?Q?gk5pRrB/rwt9U4lx9kgZWa6JlME3Q2/hqr8rZH1tYjbTJ2H26XblfVkJwhVW?=
 =?us-ascii?Q?rYB3hXKU4K72sZ7hbNfd91FTUvpzHWCRo5Wg8NRUgaYA53f344EwbBGzYU3G?=
 =?us-ascii?Q?nbjDIWzMJ3Sgz1QxYSmRnBS/s9kYVDfElRG8GXqbluwNDvWemgNM59mZmcmY?=
 =?us-ascii?Q?Es3+C/DRTi8HPfuRweyrS0sVAWQoMgIttXgnlzh4zKgzDJWEvytE4FKOLGYc?=
 =?us-ascii?Q?EYMRWu5R3dJWmChnS6yCMLf5y490tMvf3aBPGPNp85EF6yHoI4t1ST5jZqEy?=
 =?us-ascii?Q?ER4Zlpne9M9RNdJhYz3mVJtLA3B7GKzT4V0Qvm+zuZ6ebLkv?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7f432c5-7faa-4af9-3a46-08df5953d18a
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 20:01:04.2150
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5DvyIjH8wwJanG7wGZaxLWRsvh4J0yzH/SZ2tKOGGBWEG2eO1rHDYxdsRMlBHn6q
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFFF39339DD

AMD General

On Sun, 13 Dec 2026 13:23:25 +0000, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/amdgpu: amdgpu_ring_ib_begin() calls ib_begin before
>   sw_ring_ib_begin

Not reachable today: only the NVE rings implement ib_begin/ib_end, and
they are not software-muxed rings. If a muxed ring adds these callbacks,
amdgpu_sw_ring_ib_begin() has to run first so that the chunk covers the
ib_begin packets.

> --
>
> commit 71741ff06fcda11f4bf8755e653a653716ad5f09
> Author: Ruijing Dong <ruijing.dong@amd.com>
>
> drm/amdgpu: add ring ib_begin/ib_end callbacks
>
> This commit adds optional ib_begin() and ib_end() callbacks to struct
> amdgpu_ring_funcs and invokes them from amdgpu_ring_ib_begin() and
> amdgpu_ring_ib_end(), passing the job's vmid to ib_begin().
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_ring.c
> > index 411c74802d20c..ba09c8760bf83 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> > @@ -861,14 +861,20 @@ int amdgpu_ring_init_mqd(struct amdgpu_ring *ring=
)
> >     return mqd_mgr->init_mqd(adev, ring->mqd_ptr, &prop);
> >  }
> >
> > -void amdgpu_ring_ib_begin(struct amdgpu_ring *ring)
> > +void amdgpu_ring_ib_begin(struct amdgpu_ring *ring, unsigned int vmid)
> >  {
> > +   if (ring->funcs->ib_begin)
> > +           ring->funcs->ib_begin(ring, vmid);
> > +
> >     if (ring->is_sw_ring)
> >             amdgpu_sw_ring_ib_begin(ring);
> >  }
> >
> >  void amdgpu_ring_ib_end(struct amdgpu_ring *ring)
> >  {
> > +   if (ring->funcs->ib_end)
> > +           ring->funcs->ib_end(ring);
> > +
> >     if (ring->is_sw_ring)
> >             amdgpu_sw_ring_ib_end(ring);
> >  }
>
> [Severity: Low]
> Should amdgpu_sw_ring_ib_begin() be called before ring->funcs->ib_begin()=
?
>
> In amdgpu_ring_ib_begin(), ring->funcs->ib_begin() runs before
> amdgpu_sw_ring_ib_begin() -> amdgpu_ring_mux_start_ib() snapshots
> chunk->start =3D ring->wptr, while amdgpu_ring_ib_end() runs
> ring->funcs->ib_end() before chunk->end is recorded.
>
> If a software-multiplexed ring implements these callbacks, preemption
> replay in amdgpu_mux_resubmit_chunks() will omit the opening ib_begin()
> packets while keeping the closing ib_end() packets, leaving a malformed
> packet stream on the hardware ring.
>
> --
> Sashiko AI review * https://sashiko.dev/#/patchset/20261211183129.3936196=
-1-ruijing.dong@amd.com?part=3D5

Thanks,
Ruijing
