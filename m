Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797015288;
	b=mMi+4KmD3PnSaQM3zXTv0wgfsB8GKfJUnxv1IC5vRJn17RswGzCJ7XdAXXTCWOdGe7um
	 5DxnjJBqkKLlB/w1AYeM08uhXhdsvx4RWrr0hMBRj3JJdJOiERGKor/Fge2Q268RKe75w
	 8834/mw/l3FZsNeC+ilwQkrVWA+xW5PgS4EXQPDIR7hHbuTJSQQNwZaTZ2f6iS+8vIjhs
	 CLHilQ04faQL8aXd0X4qtPlx9G0fAgNmO8guatBB7pbcpT10BbT3mWh2d0Djf1I4cTbi3
	 KV6AiZ5ntp1JILL2uiEqEcvVxF/qcDb5HmSVqFwM2nFLFkAuatDj/BdiJJ/bAhDFBVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015288;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=y4/9zzs/Ty0oKgd86biEqidtIkHqZjF6LGmiuco3rBY=;
	b=QqMtf9PtAwiX40Q8tKjwdFILTf8QqpnChPgi/yyYrwk8p3BzKcIXEwTLWcWMCysFz9tS
	 VT3g2q4PjjB4wnPAxOb6QKXDDEdSQkDzIgEN+g+YebPCsZv4jMutwkXAnxNHN9HlzGiFD
	 1hm2Odl6FOvm4Z9oVldOz4aB/u9tVQgydw92xyCs2jUbrMtUZYgJ8QyQAv0ouB/23bTa/
	 jL0y/m7OLx+7DZJ2UGKX0IcEMPUa7hEAjZVtOOVDCNdZIDCZMtHLdRD6VNY2nJJdvJn/D
	 RCPmtwRbJueWFX/moF9zA8FgTDXbGKjowD9jVrgkgKRgyYzQyrF5OJIm+mSfPA7paNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=E0iefnjd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.84
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023084.outbound.protection.outlook.com [52.101.83.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129C6606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 18:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 129C6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=E0iefnjd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YtE1jrAZBVoDXhXb5SoOtfyGn0LfeHT+tlkyCH5Lg7qTLOs9aC2dIIQcvs37QPYclJJkPQfMeYzh6pEasd96+p6Nb0OI1SqTgk7YUpKQBPq8expEPtGAy94We2cXzgsR6vPL4AVaW/XEBYMmd/j1GtquEvw77dGKmxIEkg+5kdV9Z7eWWPBku9W3LI2zJSKGAvFeCZ7z+Xqfgok5YKoY2F9UJeJZ8kQof9NNDK33kyeraFB4xciiqPOhc4E9BXNw3gBU3sCRiNAdu5icS9XdqtTZATLutPFAJ9ReddHsXBXN0i4ZNAtsiNhBtrQO2FP/ks62+x7JgyHQMLb1+PdIMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y4/9zzs/Ty0oKgd86biEqidtIkHqZjF6LGmiuco3rBY=;
 b=h4zRU56mL2986/Tnl+zBQPv8VbmI2QNTubkLlS8uz1rgHXuSzl8blMEwPUCj8edE0FKl8eNzV3OL0Oee47QA815ryGsFiE+pJ0Ldwf9g01/f2sJsVgb0SKKDzlkA+iAQi4/6tlvQs67NVpq0LfaQzKBD+Nj7PWU3wl8vCOeDh5y6LMEG2y7ByJXYNMek/XPXeDDBnQd4B6bgUh8tBgl33FxlH5IRmJLzg1fK2fUylDwp3YVzotKGAOZpOK/ouPVBkGHNn5BK0DR+m5OZbCEuQgKJixI57u+DYFuZzi6zPKbMwPkQCY8lVr5wrXuep6TnE7B9xkzykTJTpi8cMG639w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y4/9zzs/Ty0oKgd86biEqidtIkHqZjF6LGmiuco3rBY=;
 b=E0iefnjdqNYGSTXh+cb3y6V7KF7LztoM9G03FbxqwgMvyehBNoNKA59b9gfDOEEc2o1tKhovmdAXVorpf2GMtWNIS60VEhY/+nv7uB8T8F8TyzrE8IFvaKtd2BO4gzFxyLa9xX+H5m3oZFs/8VAixa/z33lUjijd2vTO+DjuvRpKrqzeGCkbzK+4fkfGo1R9jhM/5e7+dpCWrC0HMrS7o8GiQonYKf+LFN9meq2mEA/9BtNsiOPFLpnwpQKArWH20fiId15zEYsTCuMrK4+rRLxKteyNqMHOar0CKNSOvekMAX4rJ25vfJ8tBEcIri0uCDQ9lnCM1ftG3FZ/LzGG1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AS2PR08MB9075.eurprd08.prod.outlook.com (2603:10a6:20b:5ff::9)
 by DU0PR08MB8229.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 18:54:44 +0000
Received: from AS2PR08MB9075.eurprd08.prod.outlook.com
 ([fe80::3f57:9ced:7a37:1bd8]) by AS2PR08MB9075.eurprd08.prod.outlook.com
 ([fe80::3f57:9ced:7a37:1bd8%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 18:54:44 +0000
Message-ID: <07c92d44-8592-453b-8d1a-02f071c23f50@virtuozzo.com>
Date: Fri, 11 Dec 2026 19:54:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/4] mm/shrinker: keep the per-memcg shrinker units in
 an xarray
To: sashiko-reviews@lists.linux.dev, Andrew Morton
 <akpm@linux-foundation.org>, Dave Chinner <david@fromorbit.com>,
 Qi Zheng <qi.zheng@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>
Cc: linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
 <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-1-3681ba9901b2@virtuozzo.com>
 <sashiko-outbox-264268@kernel.org>
Content-Language: en-US, ru, sr
From: Konstantin Khorenko <khorenko@virtuozzo.com>
In-Reply-To: <sashiko-outbox-264268@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM9P193CA0011.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:20b:21e::16) To AS2PR08MB9075.eurprd08.prod.outlook.com
 (2603:10a6:20b:5ff::9)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR08MB9075:EE_|DU0PR08MB8229:EE_
X-MS-PublicTrafficType: Email
client-request-id: e86e0f9c-5e74-4fb1-a0d9-f3590ac17ebd
request-id: 87535f99-bc1b-46e4-4b16-08df57b83844
X-MS-Office365-Filtering-Correlation-Id: 87535f99-bc1b-46e4-4b16-08df57b83844
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|22082099003|18002099003|921020|56012099006|3023799007|261022105027099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|10067099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	IyQvaGY/NQJTPcftO+ab3fFJvUHD2eLoYdIPFnClm5EOckUrKybis+DRfxewKKhpWZp46IRu+YTSlNv0l4igLpL4/vEmOpUhZ4n81AEQKK04wclau5whk/oFngnQhU5dDdkMRKBaNcrYC7OoROwRe+StxPBaKYl96K1FleP61GApI9Lmlbabe3YIzf2aiA0pcFGHwdTyTCXjWCEppulDaZs7UcB3Mnq544CBPPsUXDpKrgExjLsWUxF1AlJwLpNgvoKs3qgDDFusTI4xd+C/MzUbF+ExdfxSckUSp7HtND2uTX1ord3CzddZCXhYF+pRyk8uSwxO4Ly7fnnE0euobPN4/7iEFuLOK6Qp6SqD/BvPZ4WfBC8QB48mtWD9m2xBNEPuH0C42p2lHHpe5/skI3BhHICC6BJrZBMRWa0FAVeVW1fjsESrzFbWIBQ3e/Atmw183PEdq/nUfniSkDSKeEgeXmER6058y1yGMaljpi5I1kLiJE9537KrCbePDx+kEQ7+mt4k57fgas6oKtpLULEtb92W1KPH6swlmpOUFtsYHrUK3ml2W0e12xfcp1F99RrYCCc0k/fGHljeAtdS6SwkpcXVfl1jWNWiVlCFBqcT9nDlLC8FERlGUQY498pmQIlCO6s4sU/cdn+i5k0NjdB5jzt6lzzLrH8EJL3h+/NQm+hqeZZ+uJc3GBtaG6Ph5AyTftHeiama73oqaJA+Tw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(921020)(56012099006)(3023799007)(261022105027099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QlNHSEJGYnFZY2IyRVE5eElHUnpTTWlkMXpSQ3g1cG8zSXdmSFJRUm85TWlO?=
 =?utf-8?B?dm1nY1NsTkNWb2d2WG1oYklhTTRUNHBmTkoxSjZyczhkOWlNQU1wVWxSYXFO?=
 =?utf-8?B?ODhrUll0eVZnN1hFRGovNDArMmNReTBoZ3VhOVltcWJGOHVsOUpPN3RrdG1E?=
 =?utf-8?B?RE5iN0lnQVdTc1NiaEJMWmh4N0Qxam43WVBvTXViTGY1T1VLUXNiQ3ZiMjVZ?=
 =?utf-8?B?eUpZNjcyQk84RVdrbWdrRmVtdXNKL1ZaeHpkb1VFMURCSDd0RW01M1UrMnZm?=
 =?utf-8?B?SjQxR3NITlNsTHFEZ1JzZlVDMVpGc24ySWJZRGFpZ3h4ZlROUWpSQWtoNGdj?=
 =?utf-8?B?bm1KY0o0OEt1aDR0Zmp5elQvUU5mMWNEK2Zsb3o4ZjA3TzdCOE9HdmlvRkYr?=
 =?utf-8?B?bUVwL055blZyR0pleTFkREpnQlBCa2tIMjJOQnU2ODRQdGtRZy8vaE5Kdjlo?=
 =?utf-8?B?KzlZbW41RVpxVU01cWNBUThvL0ptemxuaS83bFlnRW5xbzRYaG9Xb0NjSG9j?=
 =?utf-8?B?MGFvVGhFUlo1c3JnTG9DRm1xYjRsd1htSVdjSncvMng4bnlBTHVjWWVCSExm?=
 =?utf-8?B?N1lDNWptUEpnMGMyZEozbmRMeXhIbnhOazI0Ym9aanpXUFowWHBCMlJDa25P?=
 =?utf-8?B?VXBTb3RYY1RrK2ttQXUvaThLakFvNmd2Q2FybWpaU2JQUkV6dnkvaHA2S2VZ?=
 =?utf-8?B?VTRjTStwQ2tZNVZVcmFRQ3Vnd1JvU3FJQ09YcVZkcWplWGFHcVZFUERWVjFu?=
 =?utf-8?B?RGl2Q2lPd1o4NlUxUWk4cVp4SnN1TW16Zm5ZRllLaFh4YzE5QUNKTnFteFpp?=
 =?utf-8?B?cDlSWE1qMjhEcUwxSG9zMjlKSVdyNTVIRlRtN24wM3JUV1BxYTdkUUxFcDRz?=
 =?utf-8?B?LzlMaGJ1ZUpmZ1BTTnJwdVJpMkt5QmFUOEljWXZEM0NETzQ1S2JTTE95UUxT?=
 =?utf-8?B?aWpNc3pvbnc3NVBWeUZwbkEzYURNWmdIV2VUMFZwcCtVRDA2UmhvT2hhMGNO?=
 =?utf-8?B?OWlIWGlCMENQUFo0ZDdFM2xKS2FXKzhWQU9NYjdkekhmbTU0cXlpdUdISXc3?=
 =?utf-8?B?VXRJdXpUVXFKYlNkMTdqc0QrbGE1bmcxeTZ4R0d2Q3MzUDJDWE5OdGdFWnZS?=
 =?utf-8?B?VjQvZ0Q0SlIvb2MxdDV3T240ZHVzbEdJNUtUN0RHTjlUMnN1ME5kNjdqc1BC?=
 =?utf-8?B?VlNHSGtyWGpwV0tDN0dkZFloYjFtWTAwcWJ6ZW96ZzJmMFE5VENZa1Q1RENO?=
 =?utf-8?B?SldkUkJmb0tGOHo4YTdmVW1KTElzWlNLZEJhSW1YRFRoRy9NNjc2OFpWRkQ2?=
 =?utf-8?B?LzZYelRzcTdwc1FZdTdqMlZIN0F2Y0FTT3JDZGx4YXhVZzJZbGNycjM1Q01s?=
 =?utf-8?B?b0FObGFRWGRjVjVub3ZOSStRa2xtdFFySnlBcnJKZDRNT2ZScFlBc1VWY3pB?=
 =?utf-8?B?QU5TL1hwVXVmL0FyQXUzdVp1QTc1cGVNaFhMZE5ocExJZVUzc0Z5N3NraDQ5?=
 =?utf-8?B?dnJCbzVnbXY1bXRvVWpKS0NjQTR4bVk4ckxRSFhxaG1CMnpTYWNrekppN2lR?=
 =?utf-8?B?elBHWmVOWVZRaTE0K25MNU83MkNUdTY2TzNWeWdyV01vdEpwYVNJZHlncTB3?=
 =?utf-8?B?eStqa2dFdGE5UmdudGVIWWtYV3VDQTlEYitEWGlEWnREVFkrbWpRNlJJTTBW?=
 =?utf-8?B?RkpneE5ZR3hHNU9qVXdrUFM0MHRwSVdvMk9XOStqYk5uZjZ6ZjU0VFVEZVk1?=
 =?utf-8?B?QUZ0SWl2a0lmdlFaWXVNOHJzelJFd0tLTkl4aWdEc3ZPczdLQ1J6Yms1VkIy?=
 =?utf-8?B?bjRIelJiYnBQSDRmYlRzWkRreS83ZmhoY3I4eTVOMmRLRWJlUkZXQkdiUVRt?=
 =?utf-8?B?Vnk1WXVvVzEvSjVsNnRhVUt4YVQ3b0lzU0FKOXZVZi9NZ1NDc0hUaUllWUNv?=
 =?utf-8?B?K0Rlczc4M24yVFdibGdiVUw2emVCMzQzamRmUG9CZndKSndLLzVDaWRXWFkx?=
 =?utf-8?B?bTBIcU10bTlHMTNXa0E5ZldyMldadEsxaWJsMUxpWlh1NmFQYmxxWW9OQUxU?=
 =?utf-8?B?ZzNrUkd3OW5GMzNTcXdGRzczQVBRVXdja2hzeWlhY3dWSkVyUStOdFQwYmVD?=
 =?utf-8?B?NTVGMkJBZGY4TGp2VUkxb0pkcmlFZDN5QzFuQ2J0aklUTFJIU0VKRERxWExL?=
 =?utf-8?B?cHk5ZEgyTU80cVdBTi84UFlyYXUvbGMzRmxSdzhIWFl3QkFucm1CRlJDK2RN?=
 =?utf-8?B?TlFDdVVnWC9ZMGNsMGM2WEVhNk9PSGFqMTRBeCtlbXlkUDhNL2toOGFnelNy?=
 =?utf-8?B?MGsxU205clpuZm8vak1kbnAwYUhidVdBVUQzMExQYk5iN0IvOHppQT09?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87535f99-bc1b-46e4-4b16-08df57b83844
X-MS-Exchange-CrossTenant-AuthSource: AS2PR08MB9075.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:54:44.1103
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XGRf/FaAaIy/htSDwDJHHZ1hlJj529NxW7JiQuyn5E1H5lZ4zgZQjKsSYlnmnPyll3dcZAqMVdN/DLIf6jmCYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB8229

On 12/11/26 19:19, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: shrinker_units before objcg spills memcg_pn_read_mostly on
>   PREEMPT_RT
> --
> 
> commit aaa1bfb2ce070ffc610a85315402da799d0535d2
> Author: Konstantin Khorenko <khorenko@virtuozzo.com>
> 
> mm/shrinker: keep the per-memcg shrinker units in an xarray
> 
> This commit replaces the per-memcg, per-node shrinker_info pointer array
> with an embedded struct xarray in struct mem_cgroup_per_node, while still
> allocating shrinker units up front.
> 
>> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
>> index c0833d853da1d..1835c5ef63f31 100644
>> --- a/include/linux/memcontrol.h
>> +++ b/include/linux/memcontrol.h
> 
> [ ... ]
> 
>> @@ -83,14 +84,14 @@ struct mem_cgroup_reclaim_iter {
>>   * per-node information in memory controller.
>>   */
>>  struct mem_cgroup_per_node {
>> -	/* Set when the memcg is created, then only read. */
>> +	/* Set when the memcg is created, then mostly read. */
>>  	__cacheline_group_begin_aligned(memcg_pn_read_mostly);
>>  	struct mem_cgroup	*memcg;		/* Back pointer, we cannot */
>>  						/* use container_of	   */
>>  
>>  	struct lruvec_stats_percpu __percpu	*lruvec_stats_percpu;
>>  	struct lruvec_stats			*lruvec_stats;
>> -	struct shrinker_info __rcu	*shrinker_info;
>> +	struct xarray			shrinker_units;
>>  	struct obj_cgroup __rcu		*objcg;
>>  
>>  	__cacheline_group_end_aligned(memcg_pn_read_mostly);
> 
> [Severity: Low]
> Does placing shrinker_units before objcg spill memcg_pn_read_mostly onto
> a second cacheline on 64-bit CONFIG_PREEMPT_RT?
> 
> Under CONFIG_PREEMPT_RT, spinlock_t embeds the 32-byte struct rt_mutex_base,
> growing struct xarray to 48 bytes.  After the three 8-byte pointers,
> shrinker_units starts at offset 24 and pushes objcg to offset 72, doubling
> memcg_pn_read_mostly from 64 to 128 bytes per memcg per node.
> 
> Every folio charge reads pn->objcg via charge_memcg() ->
> __get_obj_cgroup_from_memcg() alongside __mod_memcg_lruvec_state() reading
> pn->lruvec_stats_percpu, so this adds an extra cacheline touch on the hot
> charge path.
> 
> Placing objcg before shrinker_units keeps all four hot pointers on the first
> cacheline, or moving shrinker_units into memcg_pn_cold keeps
> memcg_pn_read_mostly to a single 64-byte cacheline on CONFIG_PREEMPT_RT.

Yeap, looks valid for _RT, so i can do the following instead:

  @@ -83,15 +84,15 @@ struct mem_cgroup_reclaim_iter {
    * per-node information in memory controller.
    */
   struct mem_cgroup_per_node {
  -       /* Set when the memcg is created, then only read. */
  +       /* Set when the memcg is created, then mostly read. */
          __cacheline_group_begin_aligned(memcg_pn_read_mostly);
          struct mem_cgroup       *memcg;         /* Back pointer, we cannot */
                                                  /* use container_of        */

          struct lruvec_stats_percpu __percpu     *lruvec_stats_percpu;
          struct lruvec_stats                     *lruvec_stats;
  -       struct shrinker_info __rcu      *shrinker_info;
          struct obj_cgroup __rcu         *objcg;
  +       struct xarray                   shrinker_units;

          __cacheline_group_end_aligned(memcg_pn_read_mostly);

I will fold it into v4 after v3 has been reviewed, so that the respin
also carries whatever else comes up.

Cheers,
Konstantin



