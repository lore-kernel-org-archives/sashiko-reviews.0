Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435494;
	b=o4ri/zGIaNJEBAV2j2DsXAnBxCXkUOg5Ja42mfjNN887DaOnPjCLcxXovTPraCauzBTv
	 hoqOyhY9DI4/0rnmwXzPfU69KR2JIvA6NabxAi56RC5sgmA3RkNEkDpLpo8LzqEeHNfNS
	 m8z2LHOTsCL6MD6QwLFbDLUjVZt/yWe9wfW1To9XnN4Ivv/Ln37nrBzFV5IaNAZRvdjZO
	 z5C8ugBc6rQuLEomkhh064tEgjBnrfBOMAC+tFoG1bgYx/vG2lUW47dCO/T2qsJ8IOu64
	 TdXggJkQhpbYeIc/wGu8ErX/gdIT+i0pqPLv+d6ypB7kr+kOZEo6L9Ikzfuh9ekl2Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435494;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jmHjtvMvpaYoig6EI5pxyrIibKhPXvWnrGnszGCMsNw=;
	b=v10vWmrHvzzF0aFF18/i8jr0NjiZwkFgL7L04igWBWHxZArngC3P1FdQtF5/CAH85wFQ
	 d65GycmU99wws23WpAk04fMHVZ6OwSNsVLRxlgvvuZUFd/3PpNfW4ZZFlJhX5+biMEv84
	 GrobtUqJAaih4jetN9FfLcmIUF7h3YMjxWD10MzIT13dJ3PcMPgqcboQ49is/bxjKlMON
	 IsUv3IM8wlRlL7JFw97h6Rzy1GPAGPCA1Hb0SF8/0OtKcVSVm3tqaofsD6eciO+QaMEBK
	 S5NoNqqSrV7IsAhf8Zd9uIIE1rFcQiuCSaxYuApwNnZtRAtsr/yiz0EYv0d5POhCIhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="f/ambF1l";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.37
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010037.outbound.protection.outlook.com [52.101.61.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38629606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 15:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38629606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=f/ambF1l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jdfhPKY1bhVE4yQvlVSw7f8HIhO0n4iTKtvjPj3ntgarNxSbTXpgPAlC8A9hM2UhgeNg4KLM6rjJ+s+AEmBcR4HHCr70j4fGW0L1ZyDfJpoCsmSfI+nggmQdPolDhasJTK4+l4JThB1DQWnbRIRR9mgorAcrYcNL2hZaCiuWLtGPlC5N3b7FcA00UXsTfz/teE4WRZYdGfX3DyjZojpyBSSXX5eg88J/lcsKICaaWL1Q12FiRQaQaLU0g/q5j4+uRgi7wDH0XFnNP8kJAuHnvv4nqSyAQPQLg8jSdsYXQEc3I8liU15qJ3XnD0l/40qvRF3syYNut+gqwhnsHHuD8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jmHjtvMvpaYoig6EI5pxyrIibKhPXvWnrGnszGCMsNw=;
 b=mrvNL2KssK9bal4LrNNG6l/wJCfLuUl5NA34kFMhWaP0fxnv4h0I85GPeu086prUJ5kTJ8zXh4GQ1MWgoV7cGRe7Cdt4WWwiCOpa4y6mkal8e+niliyuogLnoLVW0a2SAGZr/9U6T5JGQ1C1zxD8gOxitJX73GjcIJ45G/DG8/nqZmtn3lDtrt/RVv0sqqUnV4x0Z4srFr+FfuQ7AGLS1vJQHh4APtA4cc1gm8GnrSU27GHv9hFN8J0ls+1CTd7PhmIvuH09WAdEKy249okVtZIIzgoF7e/ktMb8DH1ONUU6VhJAbsYY4QyPzP7XXOZp5SKE0zpFlMSpxO+btgf8vQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jmHjtvMvpaYoig6EI5pxyrIibKhPXvWnrGnszGCMsNw=;
 b=f/ambF1lAL2mQMp6mRIdn9C6xf35Foc9kpaMTCqwuwqnwwvxHEFRH6RpP1PG4aX84U+GXnzIpEWeNGKdpbbF4sZkc0McZ1d+ib7V1TsP26FRh5Qx6v8c4sFJZK9FbozlMBl5sMSIFm3DRZ58s99f6DgkqpgkYne/rBaHrK5BciS9tGFTzWtbTyB4b1/Ln5EwcOAZNPDzPl46dTd2dCU8VN/3YRLFKM1hkf0rbo+yQuEW6BtMaXqTzMikzvURKNhQjQJB0SPyT5tY9/TCqzzf2O5J66oRMD6OjD7WnMIwAEap2vWTQw2F/k/iXdoUwpg9cUqqjOJaaJ6GeUsfJXcyNw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by DS0PR12MB7728.namprd12.prod.outlook.com (2603:10b6:8:13a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 15:37:35 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 15:37:35 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: sashiko-reviews@lists.linux.dev,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	WeiXiong Liao <gmpy.liaowx@gmail.com>,
	linux-mtd@lists.infradead.org
Subject: Re: mtd: mtdpstore: dumps corrupted or lost when zones are reused
Date: Wed, 16 Dec 2026 16:37:31 +0100
Message-ID: <20261216153730.323489-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87zeu58e3o.fsf@bootlin.com>
References: <20261216131424.3587061-2-aambrozewicz@nvidia.com> <sashiko-outbox-273072@kernel.org> <20261216142836.712601-2-aambrozewicz@nvidia.com> <87zeu58e3o.fsf@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0013.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::20) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|DS0PR12MB7728:EE_
X-MS-Office365-Filtering-Correlation-Id: 6cc186b2-f2bc-4810-f10e-08df5b8a81f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|18002099003|22082099003|10067099003|261026121527099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	MvXNJU0RY0VUmcatSP7HEdpfxclg6ET7RjFKGhwYVhbh/H8yaSI5DJ/m2WzTEuVfPTSJwZUvg4Q3RkRtYwOwsI6RT8+N1l/J3+8+ETNjvSNsQJRnE8X7hgSKv5qHVIQj0kfyfCNw177dfXAZuh1ph9HxIlqMBtTDErluBRzlyt2r5qiN6RvWhlJWZoT3JHHWfdT+p4AqZiG9mJUKyyMNKvQsV6KRucT61bUTF1muaKjUXmFOAZ8Pjx6tKU7qp1SuIYZaFYFT+O3dN46q2m1S75yNysYrI05+kXxImctPImYdxn/dE4J2W0wDRoMfwI/ZHiNRpBWLZ1qaralyYQAtYpIjhqoGwbddcJqdWv0QWBTgtnqK3jjxPh2yfjiFVYAmmY3/K9t3Y+0FOtW5XRyIF3PXoI3rb1jqod3osfn9T1fzJk2faiMUNjOUQCg2X6K6ggJ7fy7KBlwdKOeGE4lKWBVV8oL4gvJPRn332XRAUXbeqm3i25F9TkX4F/NyxJPg75kIqnECJ1kPQCROu6ieUpLDSBK4NAanRXLUVlWBWXxSPovBqopfE44VI0dwYpUG+Gzio2ylkMFxLjWOjYBzM4PbNvg7BSroFvpePuksWyRPyySB9/0G5hluBeVRbctDiDaSQpOOpR/IzOcAmq9gweDYqSO2rsi3cQOB8gssKGo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(261026121527099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RG9UM3k3ZTNpWElnOUZqeGJYc3ZBM2xvdFpUY1hHL0cwM3JPcE1RREY2M0Fl?=
 =?utf-8?B?ZmtUMER0cEhBRTdaU3Rva1F6Um1OL1VCODZSUzJqT3NoVkc4aGNGeEFPeS9x?=
 =?utf-8?B?SjN4b1pnc1VnallIaUtGMlhTdC9iNTZZVmpSYTlTMVpPZCt5aVlyMUt0dmxZ?=
 =?utf-8?B?YTQ3aS9SWUdVL0trWHE2VDQrOWZIQm0rYnJIaUFibEZwYzJFbHNVV1FwMThG?=
 =?utf-8?B?Zno2VmR1SVFNMWV4bWxDdkliY2J3Ty95ZlRZUWw0RG9JZWhUR2hWNXJnY2V3?=
 =?utf-8?B?NnRJWlZzd1prZ1lRUFQvNytSbGtaeFlFK2FjbWF5U2c0R3VTbEZyaHV3MXEz?=
 =?utf-8?B?Mk1xbzQzdnpURUxzb3hsUndMSlFsZ1MrWlNKdTlKTDcydytrUU9wZ2FkTTdt?=
 =?utf-8?B?dGJXczZDVmFhZmt1aWhMN1RCb0ZEei9mSzhnRmZLWTYyY2ROQVBBazhUNU53?=
 =?utf-8?B?SHhWN3BHd1JiN3pBemFPUllObzY2NTNXQmF5Sk9yblJrVFlTQjlIanhlL0FS?=
 =?utf-8?B?OGJKQk9NODdvT1dUbGdTTEl0cFMwWU8xK2dnOGtBZkhvU3BkZ0FWRFF6NW1s?=
 =?utf-8?B?eXMwY1E4U1pYWVQyVXpBVDlZdVZoNkU1MXRjcm1kYmYwRE9hTU1SQURSRzVF?=
 =?utf-8?B?RnM0bGZNRW96a3ZDVDJ2MU02Z2xsRUdxajZEVWY2Rk9yQnB6Y0djUDVjMWlj?=
 =?utf-8?B?YkV0dUZYa0dVeUZab055bkZRc1lPQkZHMmNtazgvTnRvdG9vUTJER1BvQnlM?=
 =?utf-8?B?bDRSSmRVaWhGVG9YTFVQSzl3b2J1OXpKUnZnSmZCNGFjQlRZU1BRTWdacENh?=
 =?utf-8?B?OEZRMVY5elEzM3NnMDBJd2VWSnBmb1NMS1dZeVlFb3ROY0ZKM2dsNmhmRk1R?=
 =?utf-8?B?dnY4bHI3aTNZQy9iUG5wWlJOZEErNTY1akxHTkc2YXdkTVE1UTVRYmwzNElh?=
 =?utf-8?B?WDg3bnZCaExCWXptd2ZOVEppR3lvOU04YzhYV2lEWkNob3Q5c2xkaFNGbHli?=
 =?utf-8?B?a0VSWjZUbnNJOTQxOGMvbVNxOEMxTFlQaWowT2lVRDR1Mm5KODVvOTl2NjN3?=
 =?utf-8?B?UXVpdmhOUVRnSmw2enNmakwxaW4zbkdOek02Y05tY1VqVlNlbENsMkNnNlhu?=
 =?utf-8?B?YjZzd0FTZHEwNTNra0N1d2I2U1ViRE9LOHNpMzMvdjJUcDRxT0hGWndpd3F3?=
 =?utf-8?B?SGRtRFlVWFZaN24ycnBwa2tHbHptVnNVM0plMkp2WksxYW15WndzWUYzb0NP?=
 =?utf-8?B?NWFvbmlHOVBiSEE0Z1UwN3NMZm82a0ZPcjQxYVJDUHd1a251Rmd6WG0xS3dC?=
 =?utf-8?B?Z1lKbVJXcWdremQrakxRbDdaQk51MlY2YW9YN2poWEFGcit0ZFlYdU5Bemoy?=
 =?utf-8?B?ZWRPRUNyaHRsZTExZnRncXNXNFdOemZqZDJnYUFnT0FzeDdmM0ZTWTFYU2d0?=
 =?utf-8?B?TFJobHVraEhlMlljaGlwbGk4VHk3V2lRNmxaeStRb3VzTE1mTm0vcWlYQ01Q?=
 =?utf-8?B?OVJMa2lmNVVlbUNva0ZGWmJlTjlBYjkyZkNndkNaRFM0bkxlNGFqSlQyL05X?=
 =?utf-8?B?NW9pNXlKS252cWJBMEdYODVKNE5kTXY0RzRxUnl5M2p2MGhpRWRNSEpmcXJZ?=
 =?utf-8?B?bzlRckVaVDBWMm44MCtTbE9ySGk0ZGRGK093QTMxVk9YWGF5K0VkTUpldXhq?=
 =?utf-8?B?YnN2Sk93Rmx4L0lWaXpmb3pZM2p5dHBJVGErL2NmdkpPcTk3V3p0aFRnOXRs?=
 =?utf-8?B?R1ZyRXVwZEh1NmZWNlAwUnFjZzVENk1ZUWt4VDM2UzZDREY2ejlzbVlPSWRk?=
 =?utf-8?B?SndQM0FoSmxvVWtLYU9wMkZPeXA3UjAzcm5FNzgxRnBTOVRIVTBuczhjV3po?=
 =?utf-8?B?WGRuZEZYbko2NUlzMkdFTXJiQTRxeFBMRUVpR2NZQjMyTU5LMUNYQzBnb01i?=
 =?utf-8?B?UFlCdWx6d0JVcDdkaCt0R2NNZVRoNGtTd01La0MvK0hEdUxTS2RBTUdUUUJF?=
 =?utf-8?B?ZGtZRTVVT2Rzb0J4Z1gySm5oUkhrTk9COWMzd0p0dXRVd25QNVNoNmtTUkxC?=
 =?utf-8?B?TXBnY1J6a2ZzT2ZIMkRzRnhsNkVvTjIyNTZHUlVoL3lSVTNQUTNUWjJCVUJI?=
 =?utf-8?B?T0M2OWt1SUNhS0RnbEpWRmMwWXNhSmVwNHVncjdqUVZVRU5LQVRwcmloRW95?=
 =?utf-8?B?MVQ3ampKekhZbGF2NGdMdGQwM0FJMnB6T1RzS0Z6a2hHVWp4Ym05S1RyNmYw?=
 =?utf-8?B?SHJyaUpQazlvSjBzYzk3UWJVSHdMelhBYVM5MGl0enJXdTVxdEVTTGNCaGZP?=
 =?utf-8?B?Y0E3MW5VZVUxbVJIRTczNElJVkM2c2RpYVFmbUJjL2RZYWRUTXdvQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cc186b2-f2bc-4810-f10e-08df5b8a81f0
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:37:35.5510
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3/QZqaCfWdI5DgSiJNgGKJA8XaMnkJWu6RkKWkSzSveCge1rt/nX3YQsNz4aUoVngvhQylf+tNQF9JywsKurmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7728

Hi Miquèl,

On Wed, Dec 16, 2026 at 04:00:43PM +0100, Miquel Raynal wrote:
> Thanks for the bug report, maybe someone will pick this up, but since
> this has already been through a number of cycles on your side, why not
> submitting a proper series? I don't mind if not all issues are resolved,
> but the ones that you can fix are welcome.

Thank you, that is kind of you, and a partial series makes it much
easier for me. I plan to turn the fixes I can test into a proper
series, and the cover letter will list the issues it leaves open.

Please expect a few weeks of silence first, though. The holiday break
is close and other priorities come first until then, so I expect to
get back to this in January.

Thanks,
Adrian
