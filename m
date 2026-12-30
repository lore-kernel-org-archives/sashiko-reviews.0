Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798645278;
	b=5nywaUZb3O0q8sJWhRWLVtuInSTYep48Bgv1juEALmxlCWibqUyxD3elkuue8jS/0o3B
	 5N+VaSiw5Y8FO76e4tzyEL87w81zDBVq3j0Nt2+XjhR9KdZmENlWsGmA07UMiI+EqRCFB
	 e7tBwE8LlBRVB+EC2wTpbLBt9t7Ux0Tlu+BvI/ayNZ2jx7HzSBpbEWfoBe/hUC1xG0vSe
	 Yutj4Q50haVMD7oU2VBiNZ8wZhfgY2GoAVimrVk95LbfxJ+PcTk+bBY9NyHD22lzuQoho
	 zumnF7oV52KYo6mtBGJX5xmx+pUKtds6gpPEkBl1OQz/Ho1O/QjkoCvO1Oth4n/hz2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645278;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=gqw+jJPySF/52cpfo+aPeZcG9mBBosK/Z9SvUJBJl3E=;
	b=z+nE6W4+wVWvwiqVa+2iHerXOp+5xl4TxyJd19lYKJbrVxZm40mDJkY5rtYflYCFW5IP
	 B0Tn31cl03esQLAY7hVeuqPTrHeul1YCMNhXZguTyqrPK4txE0mAXqKj/yxX/RNO8Jmo1
	 IV1f8iOr5RI2dHj+KObh3tPL6c05OArdAvjK/nEb8yjvS0j0ItFsaCKs8IxujqCYF8/Sv
	 CfCr9r1fORjwmPls9i9mVAAoxQGXvyvpKAIrzgC6tItMIcMjbTr0T5WvukVuujI1vcH5s
	 Fi9ifOizEJAGADcAeqnSljmGE4QfeKlABoU4BWVlFvs+M8Gs7UL9Oud0Lvlb03hqV1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=fAs+UUPK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.8
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013008.outbound.protection.outlook.com [52.101.72.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC400606A31F;
	Wed, 30 Dec 2026 15:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC400606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=fAs+UUPK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u9p4vmFjg2UxTofPrlISalV95FjHdvihrChox14tzLaGS9G3byI7qfRmlcNaWcj9Q3Z2rAn06WdZgNbzDqJzsw69zZX/gBQwlnbgZeEGQuqINulTf1nyEV5PdOVxJF8XeFOjMZOfXVkB3WJ72DwXhuXNno3GBf+Z5gmGF5VpzdDIE8O6BsvSf/XK3WxLwMRLaveepmAPVB6987d9rwYFqhUgXaziZ5RHr+CaEYIVSXWusxfTDNRuaQplOu5OTBg67mZA9exBR5mHblsDVYXrJmdUTnQTTBAmO0pwoT4+SY+BWtG4KK5Xr9NnnrUGIu66KHCJA83CrLegVwoIC+UmVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gqw+jJPySF/52cpfo+aPeZcG9mBBosK/Z9SvUJBJl3E=;
 b=tv7splm2NJ4vINQ9q9XHfoLnOmRzzqHe1sSGHMmBZFGSPRD5zC5wcH0WleoRZvcMw3w4X/WUoyLY99w4MxuMGZhva/Wdo09PD67cVl5+SSAhkiNiO1IBztNVgW2hHrDGsMXt92FGa8OzD5jUqJzDTegqoH6WfVCaYJkGMQvT/ngZClJl+KyhXMpAQ+viOg0WKFL7fu4SscqvejmuVN8oAxzd/N3FST/SSNr1S2UT2yWsXxljk+WqDbYS7rZb8DneLGuX5T4o4gUG6+ZmMoiSPjx+DvbnD+/KB8/FfUQUvUbWhdBUTH/AEISUpdLZjSzFc01uhnKskUrnpOUUrJ2u2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gqw+jJPySF/52cpfo+aPeZcG9mBBosK/Z9SvUJBJl3E=;
 b=fAs+UUPKH+g7N+HwhL1pwYOJZCDenbdOsqpwtu7R/bFsJZsZuO6q65O9cfV0ltp7TpSbLvQ4wuVBgZMFJ7rzmd6bqbxvvgIXA1RchlwVBlpy0HDfngIByQTguj9c7pee6SJzT5iNDrhZTWcMf4GaTFqoOihDeEKqypWhvuiT3IWzdNsmzwOtCx5Ct5kSvUfJ5AVD0PbfaJkP8lqnofxrZw/37wqy8E8tom05xJFXGyoYIgf+dTtj2i1Dq70BZ8CMZvxeU/+0X/lxwkgyV9c63HfU96fyqY7yDZD4IXc6TZ/OtMrmxgg4pEOs3Rp1cTPbgjuPVWrXfzGbjlWz8cQt2Q==
Received: from PAXPR04MB9350.eurprd04.prod.outlook.com (2603:10a6:102:2b7::10)
 by DU4PR04MB10646.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 15:41:12 +0000
Received: from PAXPR04MB9350.eurprd04.prod.outlook.com
 ([fe80::32e5:5c18:c725:c52]) by PAXPR04MB9350.eurprd04.prod.outlook.com
 ([fe80::32e5:5c18:c725:c52%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 15:41:12 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"mfd@lists.linux.dev" <mfd@lists.linux.dev>
CC: "Frank.Li@kernel.org" <Frank.Li@kernel.org>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, "lee@kernel.org" <lee@kernel.org>, Mark
 Brown <broonie@kernel.org>
Subject: Re: [PATCH v24 09/11] regulator: p3h2x4x: Add driver for on-die
 regulators in NXP P3H2x4x i3c hub
Thread-Topic: [PATCH v24 09/11] regulator: p3h2x4x: Add driver for on-die
 regulators in NXP P3H2x4x i3c hub
Thread-Index: AQHdmHQyoUV9Qb799EOGBw7ozBVk/w==
Date: Wed, 30 Dec 2026 15:41:11 +0000
Message-ID:
 <PAXPR04MB93508B5B703A5F631A759394FB20A@PAXPR04MB9350.eurprd04.prod.outlook.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-10-lakshay.piplani@nxp.com>
 <sashiko-outbox-276869@kernel.org>
In-Reply-To: <sashiko-outbox-276869@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-30T15:30:15.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: PAXPR04MB9350:EE_|DU4PR04MB10646:EE_
x-ms-publictraffictype: Email
client-request-id: c85be11b-d2c8-480e-bfd5-56af9598fde2
request-id: 7a79405e-87cd-4117-a46f-08df668b54e3
x-ms-office365-filtering-correlation-id: 7a79405e-87cd-4117-a46f-08df668b54e3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|19092799006|261223233116899003|22082099003|18002099003|38070700021|10067099003|261022075727099003|261026140227099003|261021121427099003|261026121527099003|261022113327099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 Nmn5f7Ac8KFZiwzakgmai2TfEZsmhpzrKby92UDxRILeATy0GHMyMSQnFJ7HkbjVrlQG9wF/rUmRvtBrRhyp/yQP1cIcHalsT36BUmsJ5rZEZQ3Vg8NOIzwEwvuGDN7SR4mWxcb+IWeSbB6oH2TsP6fMZccUCsUYXUx04oT1PozU97zLaRB21y/XowwMG+z46T2u4j62EJPTxH2LUE5izr465JdmjeusFrv6GAJoOeeB1ZMViSa1q2CCQK5IAqinEU+3Zv5na7P7BJwns3Y9H0gfm+6aefa9fqQr9gwiXaxx/GaGIGzKZPjBqe0NR/Ffar8i5aipF65awQk2vraEtiBdZGPc/ALy++n3t5zljTcWtD6BI3K9vuPYufSXbApqKuev65bp5Sr4eUBm86J8MbZDT3r9HC+G9LxUm9Tr6ZZF4jQBHEm8hO4RaFkbaBi+3+frAazRSr8Bs2LYNzGjCWBTBCHvlrC310GrvP8TK1LtbhT+f0BJtK8C/O/63ok1v+IejOLzknwZi+BqDWM4WMPCxxHKKSffFR7IVcsrwLRPiayIPGVG1VB/AtKLFvFk8vi6MEVm9pK2xkIB/TCZmgGs8av6uzws20I0Q1z7fr9Lsm6XWRVQxdreeN8j9lvcyCAX2Co3kT3XVKnmn8Edc7sSFithhipbG+GnAl1RjSF3ukiG1XLyRCd/lu6lw1yYBC7ILqxT/v+Nf/x0ohgdwOvR9ixS5eWfAl1XK9JCVHw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022113327099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?deOiuTnjNv+QcNFRjCbTbT41Iy0cGjAk2tEPmTJiynT4skZZEmEAZRmkSMbv?=
 =?us-ascii?Q?VOz9iXETjm1myBPrcwcDaNQi8tBIDVvFdc+oSfYboL57XXRXxUEEWj7ddgmq?=
 =?us-ascii?Q?jFDqidUgjhP1JSK1IupRPmAMqr+bICIuxDtXuZAOkxG+racl/NQ4Bl6xJ4RS?=
 =?us-ascii?Q?7W09X8aqb7xZfTjti87luX6VKLIEbb0K00qe0GDUv2ZgedadPTj+MaeAXr3z?=
 =?us-ascii?Q?dj8l0DYDo+KspwwZ5hGXukgJb8wRzRC6P4gl5ECAUehWef6AIPLGN79loK7l?=
 =?us-ascii?Q?HD3wx6KSO3sC/LFPB3cODBoLbr4QGk1IGcu+Mpdn7s8yMm1ZKd9sZ2UKRRSf?=
 =?us-ascii?Q?hNPa6sK7iN8pDwP0iMiA8CMciWHheFBfOsgHcxHz0A5cQcPGUC7cb6rO9TqZ?=
 =?us-ascii?Q?Qj3iT5aTmFssjAVIEMSE+W2Jwv3v+ypwGlOcCvmkWg4k8OoxUL654i35+YIg?=
 =?us-ascii?Q?Xja/uktlZ9pwKS4s1E8Jdi45EF222lDBAp8xU/5sjt4Q9wrShdRmd5ZrQ1cK?=
 =?us-ascii?Q?gsRckvnOj245XVlawr8pUEcLKeNvkO6v8QughgUBnriTj3Lq+0irMDVa6ufv?=
 =?us-ascii?Q?yP1UftWnQWD7bkbFG9byHHzz2S6sgBqHHyJnpu7zuAeI7gQ6chOqQwPhMivK?=
 =?us-ascii?Q?2V9UhmkeNWiQzWGmu5mD6CtmJgscnwb35Z8efrE9Mq4eCEz9s8PXOitZqBN0?=
 =?us-ascii?Q?uuXf9zflHTBXdjftjS/Th2hdcBNwmvUNVdWWXuP1vKpHkOpWVrfi3V1mNwqQ?=
 =?us-ascii?Q?atFmo1ndWX4e43VGrBEJrdxeZey29vUmGv/ElXD7Rj+TW7uVyY9vcDtHKLQI?=
 =?us-ascii?Q?oedTBNCexBlk5CNg1uqzCFKCglBRq+mjWi41PsrrlssP/ev0CjJEgIzVkyno?=
 =?us-ascii?Q?YRJbfrL0Qg6f7m3cs6TCWouQZYat6fgfghGuuhGtABMHVzZfMQSC41mLSzrQ?=
 =?us-ascii?Q?w9DaIt5WRdFjs2U8SjvE10UNFgb4i55bnNWL96BbxFKb752tSkN0IcjO3da6?=
 =?us-ascii?Q?vCaA5u/zm85vC+vhL0ZS2fPswtsZNe9C46V/LJLRbq2Gl+DiYsshikrgDY2C?=
 =?us-ascii?Q?7Cy7xczHLvvJLWSfnZaqxLHXINgNNkKU79d5nxqCwUU7rdNKO9XyYVT6wIbx?=
 =?us-ascii?Q?br0F3e6y2EpE8i7Fhlrov0nlWF1urc3liJvLGPqVmgZQ55Ig2/vulC/R+Cix?=
 =?us-ascii?Q?tV3ibH1D5xTPfcrs1qTRWzC0zfWz3qqn9CsbAG1qzm28VbX7H2toJpw8lIYF?=
 =?us-ascii?Q?3VQK5xC2gRhcui5IRs6lxgWGQE/OgJG8a0BjDIKyXyDDbI3EsqNslKWhO3j4?=
 =?us-ascii?Q?VmFs/c4A8+YLxUOd1rpiM4dW+mjjhGT+IJ58kPGiyiMEFBLnsMqek/52ekEx?=
 =?us-ascii?Q?LiN8xMisOaCYIMsOyOkBPcGJdF+ZEsrJmeasPQMSyUktk64ObOf78mCsMsRp?=
 =?us-ascii?Q?XEaNL6x5jbzotbGvPJwuxk4YHtAeZUh04dO+1+OcRC7CIaiQmCAgLXbEZ44h?=
 =?us-ascii?Q?WO5nLfjGrZnEJy/vVpLSey/1EBybcgdrD5WvFdR72yc+nZ4vi7bbLOBDFLsA?=
 =?us-ascii?Q?2tpf2aahZfa1hnqRgJQI10xQOeXkbN3K4ObuTyVGEfjDvbs+cdGJphFDFD+o?=
 =?us-ascii?Q?IFq34x2FdDDVuE4z7oDdhA+P9DqAGeHjvCf9vmEN3x8FX3SvNov2sJEDipEm?=
 =?us-ascii?Q?LCyFyHb5cA7saKK4R1S/Dl/3z6mPkGrMn05ytV6ZTw9LsQUPeD1/gUkjhz1J?=
 =?us-ascii?Q?xujY3eY3nw=3D=3D?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9350.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a79405e-87cd-4117-a46f-08df668b54e3
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 15:41:12.0500
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UTti46I+pBgOdAvdfN6cv5a1MhJKDweHwtqniFQ4WDWZ9VE5xgzeRrcWLQMJ5+T08PHzr3hPXHFjyyemcdwwfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10646

> Can the unused register/bitfield macros and the struct
> p3h2x4x_regulator_dev wrapper be removed?

I'm considering removing the unused definitions and struct
p3h2x4x_regulator_dev, as the regulator callbacks can directly use
the existing struct p3h2x4x through rcfg.driver_data, avoiding the
additional allocation.

I'd prefer to keep the hardware unprotect/operation/protect sequence
explicit in the individual callbacks for now.

> Do p3h2x4x_reg_guard_enter() and p3h2x4x_reg_guard_exit() trigger lock
> context-analysis warnings?

The custom guard was introduced following Frank's earlier suggestion
to use DEFINE_LOCK_GUARD_1.

Since then, the hardware register unlock and restore operations have
been moved out of the guard to allow explicit error handling. The
custom guard now only handles mutex locking and unlocking.

Frank, would you prefer retaining the existing custom guard or
replacing it with guard(mutex) as suggested here?

> Can calling platform_device_set_of_node_from_dev() here clobber an ACPI
> fwnode and leak ACPI bindings on device removal?

I'm considering removing platform_device_set_of_node_from_dev() and
setting rcfg.dev =3D dev->parent so that the regulator framework can
look up the regulator descriptions directly from the MFD parent's DT
node without overwriting the platform child's firmware node.

This would also make the MFD device the parent of the registered
regulators, while keeping their registration and cleanup managed
by the platform child.

Mark, Frank, given that this patch has already been reviewed, do you
have any concerns with incorporating the above changes in v25, or
would you prefer retaining the existing implementation?

I'll proceed based on your feedback.

Thanks,
Lakshay

NXP Public
