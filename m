Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796669825;
	b=W0L14dixvCsssqOrEb2BkuFJYgc+t2LbwSejFGkSQlSqNgBTR0evB1XSjdG0MTz79FhF
	 YdDo8bb/NGeODFHjdnvB4wjGhsACKUSLHtudLKQyXIwjU1B0nxi7LMNt17xIH6JFey441
	 y/K4ZOBCUhNLudlxXkiWYXZIo/0HaGUm+heojhHmEbnWR0Aq9Wd0Aafn4iiFGwSWpRPub
	 u0aSe1EHL3G1e7YfiEkl6wvjuyRT23vzprmm2ohQIF4r6az5+oTR4DAulFLVzACZSFyoY
	 ICJyJN4pHxYFrxWqgrPOa7d4lfFKZcKKkO5mCMUL7vjSpwX+q0bmMd4PdFUMyO72O1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669825;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=cZdFi9/Y2lBO0muHqlnB9YM7ocsvrePc0x5I+zq6nNE=;
	b=qRi4igEvu5feWWapPKOXGCU5IlNdUu9GXqfFzrEy23NQUZtjPx4oEtQuHSntHsajbbiE
	 HmW3R4NbbgV575O6XsOouaMUb13DIgYRdE9iGsR7i/eLenaHyYEOs2TigvxQ7pM2ogjcA
	 Lm9oTAxta2MlmaTREMZ5zK0vLiBOHx+nYmkESivfzwVYLMinM66YpMXcPViHCIsQPpXcn
	 EnIzkRnub/OgR6iynM9rh5NOTtp1IMZDDip0jVZ56cGkVKYQgQlNoiu4vvkSrXyAEpn44
	 h82a//9Zwg4JFVQsv0UTDHLGPqtQeEmCN2e/ewiVfhHvbWwJtKsUFCQg0aF0sY7WrAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QCdT1vCA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.12
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011012.outbound.protection.outlook.com [52.101.52.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F81606A32D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 18:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F81606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QCdT1vCA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YJ06ffN9/Nv3eHTXdK6agHNvWyYjd7G8B7p8Ss9yubGgGXHgqHiAkUxNnN+o5TlkO+e1MHvvS0nJHv8U27XIixA4VmOnM18lg6wcZfH8HMxIpQkv9BB1qyDKLg15H/UAhjUz2JzDbjPJ8jSpz47HtRgxTURCycF/3uLgWC8EGaZ5J9iEwb+OC8lNwZcprGVIMitMQi/TagPbZ1u/QhwjPZJ+1wQipSgBxmP5y+XQ6BX5z9F8VK4HbsWxTvsqsSPj6C5W7DFWOmwYNOEfHxoz3LYszMOo97v3h1TUu0ykofwVoMVkUiAS/ucwNvIBkJJf7ts1LxnjxHSs0r3C2Gvz/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cZdFi9/Y2lBO0muHqlnB9YM7ocsvrePc0x5I+zq6nNE=;
 b=Q1JMwKqEy+0mN/gOuzJ2zmA5k6/vDmLuygY0vzgJhCC7EQUbnm7at2Uw0S/881megxkTEEwA8IATHqA8gdlTzyx+EqKHOUmXWNG02H9yMlmeJ9Hot5NxhqWjNBosXAs2Sa/Kq60WubOe7ukun5eIoM/sTIaxTn3pOqrqf3+DkYujBACbu2SRsa1eYhOBezZkcsqBxJEOflY2VR+dv1WDFb3oJeoxgBwGoo3MBPMfUkODBlpWd/bl9/Z08i80zaxXj5ENxe0t3vOXRtaEkiWlidCNvGxJJhUBu6BY0/xLx9t+yJsktkXxrjQiYwVrjPs2tpugCGCJkeTkf/0m8jJY1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cZdFi9/Y2lBO0muHqlnB9YM7ocsvrePc0x5I+zq6nNE=;
 b=QCdT1vCA92eYzd/4stcz6/Q15CV0emEcPWqt+uFxvknCs2lTzqcF6BuVAZvbZgMCaPE6N16mpN6aRot0fxnTG/PO2Rtwv+QK0Hlt9UtGAixQA9E/guPXPUgwz1ikP8LTIZRCFp4U8YG7MKC0vtDtjnh++cvsyHMNkTHTAOEbjIBh0HyN14l+O/eklbw3WcSxGvB2B1z7Xym4z85yKSpruG1q0bJiQlHUXj7yX5z050rRFXQ0xCZVDJaGiS2GuhCQ6GX+foa0Tr38wZmDwaq6SI1foGEAOmKWb1vXLGcMWHsGHyM02J7SJsRkY//9TJO+1D2EKjzlLPnn0ys/ZkagMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CY8PR12MB7100.namprd12.prod.outlook.com (2603:10b6:930:60::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:56:58 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:56:58 +0000
From: Zi Yan <ziy@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v2 7/9] mm/huge_memory: avoid transient none PMDs during
 lazyfree reclaim
Date: Mon, 07 Dec 2026 13:56:55 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <B6DC246E-E385-4B15-9B37-EAF6DFFCA5D3@nvidia.com>
In-Reply-To: <sashiko-outbox-251075@kernel.org>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
 <sashiko-outbox-251075@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1PR13CA0074.namprd13.prod.outlook.com
 (2603:10b6:208:2b8::19) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CY8PR12MB7100:EE_
X-MS-Office365-Filtering-Correlation-Id: ac669a85-b382-4f9d-f1fa-08df5493de7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261021135927099003|261026121527099003|10067099003|261102123227099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	FmKdYBsx8aJ6v05iKASqkgZocxmU6en1KLTbO76H+PfTEheo2tvnB9OS6ht5QZUKUGWpxMr1aBR4tHq9jymySt4lGgiulRg2ODU9kOXJH3EZUIsgnSxWmHHzTTiRZVzMgBGx3AFqzRA6CKrUcyPT2I1TYc8p8flvLnRXQ5wiEaT+EOEjz/OYq9KK6tjB2TdOG9AuvTUttgNwztHyQIuXVpaE1iibeAzkIXrTPK2ledMt2eul2SdvEDqX/7/GiaF7pF0QEDVFkuvxIjTmZ9z2c7QBjM1oTtX9mUJc1p/QBiU6uAUHLPWm+KKyGnaa6uJcigb6WPYQU6TJcnmqPeBhmKCdv8N2vnFZCFIlE5fDcVP7ES5TL5b2OZ40Lh3TIfWYYJVsl/U4KFXinwumD+D8Ph8r/5hihSXOKI9+J1+bXJRAKtDQg+9yOppwV6WEluFs7mGN/KYyvb6wHjnAnWoZ/dauZK3NuEFAOF5J8VdtVWIDAMF9GbTeQ5P8NBf2VgfOYiwnUkRFrtjHMW80MaNXfC76nZvxk4nD5IV3BmyHjl/Yf9pVhGEZsoitnH8HrdLuMFcvfOjRE3vjiLw6RSAhmEgUri9C2IQQ4FbcENZk1pYHlJouzW1ww/0kLITTjz4DMlYBki6GkNRQ+og+ZAVtfNYpyCFdx8qhGEaeEIvH3/Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021135927099003)(261026121527099003)(10067099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T2k4cXJFcjdBYi8xQklsekN4UkpDVituSjJrbzJTdmVZRWRIVWhWU2cwZ0ZY?=
 =?utf-8?B?ZytTSERJWWpDa2kxdkx4SU5wMi9NLzdQZTZzNFk0K2RZUEQ4WXBuV1N5Y1M3?=
 =?utf-8?B?QUNieTFRbU9WQkR6MnNHVFlXOC9CWm1VeXVNY3V6TnZ3UlhBY1ZaNzZ4cFhF?=
 =?utf-8?B?WmJ2anVPVWFOWGNwSHFOb2VoMmZjUDFqaTZQTlY2UDZlVW9OaEJoQzUvOGhR?=
 =?utf-8?B?cGQ3L2pkQm0xNEJoWnpKWGtYSFIrT3o5cFJlZDFxTEk0bWRLWmlyNmVLOWdr?=
 =?utf-8?B?bms5engxbTJzd0NXb0ZZZHRYTnBUcitSUnZqeHVVcDZXWTZPaW9VcFBDMkxS?=
 =?utf-8?B?RDYvUFNmd0VjbjNIYThlTWowWkEzdURveThmK0RxZ2piN2RObWxVRzdqT1d6?=
 =?utf-8?B?bFNUV242aDVkdVVIMVVESndNSms0a3JvV2FZZWZpWC83UGlFSE1TbWc3NjBw?=
 =?utf-8?B?bWdMdjl4M0ZnVDlka1ZnRG95NW8xQno1UUxoODVsTExQeDY0QmNZSHVwSTIz?=
 =?utf-8?B?a2JwazIzTVE3YldKbmJXaEpEaG5PT05ZMHl1S25qcDkySDlNSzQyV1g4VWZV?=
 =?utf-8?B?ZkNZUndwMEZQNjlhaVBtN1Mxb3NBUDBjbGYrYWpEVnhtejdTa1JWbnNWd2ds?=
 =?utf-8?B?dUcvMVpzeTlYcUxkRW5hT1BGQzNQeHBxRXU5K3hEUFAyK0wvc1dHSWxXTitu?=
 =?utf-8?B?Rys2MXprWk14b0hwWHNXOUtqalB4eElwNjF5cEhpQVl3a2h5VWxCQStXTVRI?=
 =?utf-8?B?aHNoNDJ2WVl4N0RBbTVYZktEdXg0aHRsQ0VLTmxkYzV0ODBFUWF3akxOSU1z?=
 =?utf-8?B?dTByZ1RwZFFEYUNCSGU4TUErTXVhbDMySVp6REpmR1pTbTI0c21pa3pNT2JX?=
 =?utf-8?B?ZWNkYWF3WWo4aUNuUVVDYysrN040MjlYc0R4NTNVVHRGWXdlUExSbVN3L3JB?=
 =?utf-8?B?aHludmttVmRaTHlwcWxMcEovRGphcjJjc0pQREI1YndjMTVwZDRydXZvT21K?=
 =?utf-8?B?T3Q5S2YrSkFzWk1SaVUwZzJ3TUFiMC8zT2lPM2NJZFQrZDVYT2pIRVVTem9i?=
 =?utf-8?B?elVJOTFKSHZOTE95cjg5eXQzSGZrK2RDQWpOWkF4UFRSVXo4em1tR2trU3ll?=
 =?utf-8?B?SHF6ajN3V2o0YXdaUDNwNFhKMXp4VXRCSWFRVllweVRtOHg0cjYrK0N2d241?=
 =?utf-8?B?cWQvc0M5VW5lTldIWHZpYUtlUWgzcTdqVUdVK1Fwdkt0c2RQMkMwR3lOZVVF?=
 =?utf-8?B?cnR4U2F1Y2Vzdm1tKzNnU3JVMGo5OVVybnQ5RXVpWXhxL1NYQzBnVkM1ZnN1?=
 =?utf-8?B?L2F5cmxIbUcyLy8rTCtoeWY1QTVKMUw5enFUYVNrYldZWTVWOFNOM1l1UkJq?=
 =?utf-8?B?Qm15b0FZTkxpQytJOWd3emZJeDY1TUVzK0tPdzl1MldkalkxcFB5ODRodWww?=
 =?utf-8?B?MU1BY0Evc1ZtN1dqSFNtZ0ExZW1zQVRiZkIvaFpYL2pFUE03OERjVXFLTWZo?=
 =?utf-8?B?Q01ybzI0M1RhL2pvU3JtVzgrQTIrTmhuS3dCU2s0c21HTGx6UTFnYWpqaVl0?=
 =?utf-8?B?dEFQOVdzdk9BT0F1SENvcGFmbkxyODRrYXRWY0V6SFI3QW1mV1BlMmJ3RFEr?=
 =?utf-8?B?bUVSNlBhb1QrU1VqanBqZWJnWVdVQlk0d3NBY1ZkdkZDYnQ4OC8rNTVHU3oz?=
 =?utf-8?B?eWtieTBZeXBqNlJyY1FhQjJ2TVM4TnVWZGR4dUZUenJOcmJkUFBaQnZZQU51?=
 =?utf-8?B?d0FkN2c0am9jT1U5dHF1eHRLNmlYcTJRNHU2TG1FZ2hTL2MzWWNmSXFrc29R?=
 =?utf-8?B?c3NxY25GdHZpdkllck03d21SRXluRFRsMHREMldTb3JmdWRNcWtMMzVZbVFj?=
 =?utf-8?B?aktzanFyTXJDNi8wSWRid3czdW1uVHV1U0dYVFF2STJDOGdMbEM1bG5IL3pU?=
 =?utf-8?B?VXJKSkJnSXZ5RDFEM2hhWm1pelFkUlpxRjBiUEEwb1pVVXBKbFJRSEc3VTBR?=
 =?utf-8?B?SzZwMC9Wa1Bnc01KR0hIVGtSd0Rpa2IwclNxQzUrM1dkNEpDMDgwd3hHM1B5?=
 =?utf-8?B?Z2JMdTd0a1poemFpVy9GTFdCUFEyajA3Z285Z09GWHB0M1djZ3BsVTh1NGhL?=
 =?utf-8?B?ODJVcGp4TUtxSTFPUmhKYmlnajlheHVIb0xXSDZxTXpnZ1loc2d5Mm41TEJX?=
 =?utf-8?B?Njl4dzJ4bG5VWDg1cWpJamIzcUUwUFRqTnRHOGNXSnFWMUdFa2RuOHkwOG55?=
 =?utf-8?B?c1JUWXJoLzJmYkRaM1oxQ2hBRDFGN1dCUDB4TlY2R3Jsb2ltVitJYmdadzRk?=
 =?utf-8?Q?cWdkgFSay03egKkMK/?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac669a85-b382-4f9d-f1fa-08df5493de7c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:56:58.0399
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yw+Mw6KIUZaE564QrvrXeGR+6+WLPmRjkbOjaDkg5dZk/fZhB7kB9MMkI4DjEbSU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7100

On 4 Dec 2026, at 23:19, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] mm/huge_memory: pmdp_invalidate() breaks GUP-fast sync on
>   32-bit MIPS
> - [Medium] mm: doubled flush_hash_hugepage() on PowerPC64 Hash MMU in
>   lazyfree discard
> - [Medium] mm: doubled SMP TLB cross-calls on sparc64 in lazyfree THP
>   discard
> - [Low] mm/huge_memory: commit message omits that PMD discard is
>   currently unused
> --
>
> commit eac5b1c8b38dc617c570fb7825525d02213dcb00
> Author: Kyle Zeng <kylebot@openai.com>
>
> mm/huge_memory: avoid transient none PMDs during lazyfree reclaim
>
> This commit changes __discard_anon_folio_pmd_locked() to invalidate the
> huge PMD with pmdp_invalidate() instead of clearing it with
> pmdp_huge_clear_flush(), deferring pmdp_huge_get_and_clear() until after
> the dirty and reference count checks succeed.
>
>> Once the remaining VMA
>> links are removed, the folio's positive mapcount no longer guarantees a
>> live anon_vma. Racing lazyfree reclaim against MREMAP_DONTUNMAP as an
>> unprivileged user reproduces a KASAN use-after-free in
>> folio_lock_anon_vma_read().
>
> [Severity: Low]
> Is the present-tense description of the use-after-free accurate at this
> commit?
>
> Commit 984c0700854e ("mm/rmap: don't discard lazyfree THPs at PMD level")
> already removed the sole call to unmap_huge_pmd_locked(), leaving
> __discard_anon_folio_pmd_locked() unused until a follow-up patch
> re-enables PMD-level lazyfree discard.  Mentioning that context would
> help reviewers and explain why Fixes and Cc: stable trailers are omitted.
>

Will fix the text.

>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 716bcf6873656..72322bb86ff4f 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -3660,11 +3660,11 @@ static bool __discard_anon_folio_pmd_locked(stru=
ct vm_area_struct *vma,
>>  		return false;
>>  	}
>>
>> -	orig_pmd =3D pmdp_huge_clear_flush(vma, addr, pmdp);
>> +	orig_pmd =3D pmdp_invalidate(vma, addr, pmdp);
>>
>>  	/*
>>  	 * Syncing against concurrent GUP-fast:
>> -	 * - clear PMD; barrier; read refcount
>> +	 * - invalidate PMD; barrier; read refcount
>>  	 * - inc refcount; barrier; read PMD
>>  	 */
>>  	smp_mb();
>
> [Severity: High]
> Can switching to pmdp_invalidate() break GUP-fast synchronization on
> 32-bit MIPS?
>
> On MIPS, pmd_mkinvalid() clears _PAGE_PRESENT, _PAGE_VALID, and
> _PAGE_DIRTY, leaving _PAGE_HUGE, _PAGE_WRITE, and PFN bits set.  Unlike
> 64-bit MIPS, 32-bit MIPS pmd_present() in
> arch/mips/include/asm/pgtable-32.h only checks
> pmd_val(pmd) !=3D (unsigned long) invalid_pte_table and ignores
> _PAGE_PRESENT.  Because MIPS uses the generic pmd_access_permitted(),
> gup_fast_pmd_leaf() still treats the invalidated huge PMD as present and
> writable on 32-bit SMP kernels with THP and GUP-fast enabled:
>
> CPU0                                 CPU1
> __discard_anon_folio_pmd_locked()
>   pmdp_invalidate(vma, addr, pmdp)
>   smp_mb()
>   folio_ref_count() =3D=3D map_count + 1
>                                      gup_fast_pmd_leaf()
>                                        pmd_access_permitted() -> true
>                                        try_grab_folio_fast()  <-- pins fo=
lio
>                                        pmd_val() recheck passes
>   pmdp_huge_get_and_clear()
>   folio_remove_rmap_pmd()
>
> An O_DIRECT read racing against MADV_FREE reclaim can then pin and write
> to the detached folio while subsequent userspace accesses fault in a
> fresh zero page, causing silent data loss once PMD-level lazyfree
> discard is re-enabled.
>
> A prerequisite MIPS fix is needed before this change, either checking
> _PAGE_PRESENT for _PAGE_HUGE entries in 32-bit pmd_present() or defining
> a MIPS pmd_access_permitted() that requires _PAGE_PRESENT.
>

As an example, commit 69b686ddd579 (=E2=80=9CMIPS: ingenic: Remove
CPU_SUPPORTS_HUGEPAGES=E2=80=9D) shows that 32bit MIPS cannot be built with=
 THP.
So this does not apply here.

>> @@ -3699,6 +3699,7 @@ static bool __discard_anon_folio_pmd_locked(struct=
 vm_area_struct *vma,
>>  		return false;
>>  	}
>>
>> +	pmdp_huge_get_and_clear(mm, addr, pmdp);
>>  	folio_remove_rmap_pmd(folio, pmd_page(orig_pmd), vma);
>>  	zap_deposited_table(mm, pmdp);
>>  	add_mm_counter(mm, MM_ANONPAGES, -HPAGE_PMD_NR);
>
> [Severity: Medium]
> Does calling pmdp_huge_get_and_clear() after pmdp_invalidate() double
> flush_hash_hugepage() calls on PowerPC64 Hash MMU?
>
> On Book3S 64-bit Hash MMU, pmdp_invalidate() clears _PAGE_PRESENT and
> sets _PAGE_INVALID while leaving H_PAGE_HASHPTE set in *pmdp and leaving
> hpte_slot_array intact after running flush_hash_hugepage().  When
> pmdp_huge_get_and_clear() runs next, pmd_present(*pmdp) is still true
> due to _PAGE_INVALID, so hash__pmdp_huge_get_and_clear() calls
> hash__pmd_hugepage_update() before zeroing hpte_slot_array and runs a
> second full flush_hash_hugepage().
>
> This doubles the 16MB HPTE and TLB invalidations on every discarded
> lazyfree THP, adding redundant broadcast tlbie instructions with IRQs
> disabled or repeated H_BULK_REMOVE/H_BLOCK_REMOVE hypercalls on pSeries
> LPARs.
>

It only affects performance and can be fixed in a follow-up patch
from arch side.


> [Severity: Medium]
> Does this also double synchronous SMP TLB cross-calls on sparc64?
>
> In __set_pmd_acct(), sparc64 checks !pmd_none(orig) and
> pmd_trans_huge(orig) without testing _PAGE_VALID.  Because
> try_to_unmap_one() does not activate lazy_mmu_mode, pmdp_invalidate()
> triggers two immediate flush_tsb_user_page() and smp_flush_tlb_page()
> cross-calls (one per REAL_HPAGE_SIZE half).  Clearing the invalidated
> PMD in pmdp_huge_get_and_clear() (or restoring orig_pmd on abort) then
> runs __set_pmd_acct() over the non-none invalidated entry and triggers
> two more flush_tsb_user_page() and smp_flush_tlb_page() cross-calls.
>
> Every lazyfree THP discard or abort on SMP sparc64 therefore pays 4
> synchronous TLB shootdown IPIs and mm->context.lock acquisitions instead
> of 2.

It is similar to the above one and can be fixed in a follow-up patch
from arch side.

>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma=
_uaf_fix-v2-0-3d4c746e8839@nvidia.com?part=3D7


Best Regards,
Yan, Zi
