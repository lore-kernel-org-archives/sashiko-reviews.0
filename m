Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229063;
	b=gsJNgANyCcq87pMWhisX0Po8FxbiAExXAjEJsODCQkE5p/av8z8uH+PYLlPyXz6/f6CA
	 T3V2xxKDkxkPH8T+SSvXa+46ry0678BAOg+ddwbKs9KCU/T6GIhNymJLes6fRQ2fAQGqT
	 df6RzlRho8kuQfG/+GmHoB0t2xJ5pyKn28lqCCPtKt7PTBKBTU3xQky0xvoAB7RU+OUN7
	 zk9cPADOOqyMKoQcnbQ1mBJlSDhOKLHLDI6aZ7M5edLJktyAXtTsplEmb9IFT35q6DWxs
	 QbJFX4RrXip23hh3eCoOfZ1EySVgoHCmYHvWvi+aFdfbKr9cMbxf/Dbgbp+DVSguiVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229063;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=GWXNQx+Olw5V/GWS/+iwRCWqj5ZYQgb6s/iSlTp6E6g=;
	b=vpkoruF9gwjXHuD2Kz5VXB+ixwLI/8lwhLaPiTvI/SS8PgUSS183AVb8Pvqen8zFUm9a
	 T5HkiYlxO+iC6NU5BG81DkRR/PMOwfX7mXY5qutJaJAgLJBDDqSSSFdxSdjmHt6HSfiJP
	 EHo0SRFvZArsofTG2rDFSAeccsWwhxcqv3jtWEImpYK7/htIbPszxPhsQCQ/V9CmGV/vD
	 UQBmGblg3KxfCvZU+StBiwBJg2Iiz0kplh1+ChBskJJpCmIdJpRwMTGVM/nfJFxyTqmaW
	 kITdmKtV8SX+JHLtJhvhRomv2L7oYaXUbx+rhU0GfqQ3PW3L6NcFjDYaQmOf3EWAY/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hKMp2l2f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FF0606A32D
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 16:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hKMp2l2f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796229063; x=1827765063;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=GWXNQx+Olw5V/GWS/+iwRCWqj5ZYQgb6s/iSlTp6E6g=;
  b=hKMp2l2f1wdqWhPFKRNwjiDUpeD/cG19wIciXXs/BuWsnR/9R8DIraBL
   77rqtDjzJoTxY+m+NauoBtR7sCEqDVQ3+BEkAKnLHpPoGigIniNZuZ6x0
   dXGe+ohKl8YE+SVWCsemTr9kejqwENmMnFISHDAdF0+bTUsBcNjDndJ+w
   TLwxsfrlXPFWxHToWRkErpuFy/dH3xCepyscBpQDmgrux7XFND41nx2Rg
   q/cEIzm953zlD9FnWESYfMe1/1IEEyLRcPW9/HP/o4zoGyg/NXDnBo9I0
   Z79Oy2DyIxRW0wd/cdcFHwhg7GlzGHRgox8XyW4qKNeu3PXivkYnUHjop
   w==;
X-CSE-ConnectionGUID: 8e2M/ikuRp+6E6kgrwIxHg==
X-CSE-MsgGUID: F+ye9MFKQ/Cx4x/FVzko4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5165483"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5165483"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 08:30:57 -0800
X-CSE-ConnectionGUID: eBFrxgeVTQK+/kSkjtSvqQ==
X-CSE-MsgGUID: p+DJ6zNeQ/2mZ0lNLltG/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13590094"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 08:30:56 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:30:55 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 08:30:55 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.23) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:30:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QzEGpl+qAStfFg6WwyzvzJPqjQWWAtCFYAwJNWKf2N8gxXHB52KNGT4JqobleO47xiz3PpqHSplONFqG2pb95tcpq+LmO8Mtuws0S7LUM4N1gTfXW/hJHcJByMHwYTxINOttTtOWFyEnp88KJWGuBmAGGAHmx7O4tfr98AS9tVwSIi8pRFwG3/D3+mP1rUT91zf4IBO4lQIuorAMmv+QZTRpTyt2sSRkWcK0MSeS5R59E2d2qHN664ukOQnao2B2EzZxO85c44bsbN/QYeei1d+prUP9mc8j9NJkhbuUti9eJgOfetN0k1luj98AXpTn1+xetA79/PB6m0HdhSFRVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GWXNQx+Olw5V/GWS/+iwRCWqj5ZYQgb6s/iSlTp6E6g=;
 b=waCtntqVvEXBUczDv4wnBlorAAQFET57THk53N8n5CYVuDAlSGSDGmC5R3/9wHfRsB03M3FPpkRrWZdEOAdr4xJzS6G62DBA3gCAApciWK7dndxTw3bK/sTUzixM0OJadDJK3WKbMLfkmkGhB8H0YfyG8HUbXWE2xAV3QajYtrORVn3wzpQVQCCIAWB5d7r0hrcAVxaykxU14rkaPklOFtAreOkXg1Dq6hhLH9TPJYPff9rcyNhuiA4fn6eFyutXnNNfGVQGQikiSMGYAylA1cRK40ac2qz6h6aHCb+Qu+pdiQndKLp7XJPNh4mDCqPUwOV/uUENxn2oFjjxbtBw6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by MN2PR11MB4551.namprd11.prod.outlook.com
 (2603:10b6:208:269::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 16:30:48 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 16:30:48 +0000
Message-ID: <2d779d04-d018-43e9-841f-fc27a015d2a5@intel.com>
Date: Wed, 2 Dec 2026 22:00:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 08/10] drm/xe/hwmon: Restore fan user tables after
 resume
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261202125637.1581881-1-karthik.poosa@intel.com>
 <20261202125637.1581881-9-karthik.poosa@intel.com>
 <sashiko-outbox-245851@kernel.org>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <sashiko-outbox-245851@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0125.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d5::16) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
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
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|MN2PR11MB4551:EE_
X-MS-Office365-Filtering-Correlation-Id: fe513c59-846d-4296-f060-08df50919f0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: WGRVVXS7Mk314XBCxmL9fiXdtFyoFWctgzLlDHScbVBkUhkQ/IHEUtxl/fGQOoeS1Brw6TATuZYHWp+adZrlk9VCz5IQAmusamK4JpHrWV+QRlLdhIhcFQYZCz2l0uiLwZQWuX+X1GSTlD0IM15QiH46pNdE8o24OfskIlRrEe3s9sti+jGnP77bHz+oTCRszkS7yTrCRA1uP2Qgj7RvRsT/KDR4nPcJxv8R8TSLJC2jQmGqH3SlA15QrwG5y1tUUKJlbyPYYItd0VeityzvlIOLKfnTn4ZehQi5Awnq18iSnA1909pCgVGa/R8kpvwCxaz5QvLmU+9b1QqBwOhkttjW/0tT0wFdWpJbSPf12anO3zUZe9Cd2NFdp1ZR/2NCo6HsDr50Uql8oMDKOQ9gP3R/DuqEe/Lm6HTaMx7Yl7QNvmhj3zkk89bID3B/1QBDQN+EaUJ1xCI8HT+yBpNoLHe8u4n5+UWvaKNo7uIbInMRn1qEdtugdDU+yGI6ToWOuySXhZ41pWzGLQJ/i/Md1LPTXiNjKp3CX4p4zF17ZyZCCyNYF9s7EN3ZESaT/41DTR0+Z7LnVIX7QuCY4rIgag5itPhblPw/T7lSIFmOK6GFc7dDtJWlCpGqx2hdqMs2RURAHjjVpSUqyK4GYg4oz0rNYnLHK08ecdYC1VBeON4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR11MB960200.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MnFQNXBwRmxGTGpKRHF6WG41NEpnd1p3QWU2L3ltc3dzNzFwNWIxMy85SUdt?=
 =?utf-8?B?VEJZaWxjR2NjTEUvYWZLUkxQQVJZTkQrSU50SW1QenlYb1hqT1FBeStTdk1Q?=
 =?utf-8?B?cU1rNHNZbkY4VHpmaXFxejh4R0NtakVkc3RCRE9TTk4zWkdXUU1Ud3ppczdI?=
 =?utf-8?B?WURvRC94bDB2TFg5TjAzd2pobE94QTc4N09wbkhqQlBCTXpWSVBiY1Q3K1Yr?=
 =?utf-8?B?Q2FYaFNKaFNOL09oSG50WlMvcHNyUVoxSXcvMFdkWHl5cUJwd2V0ekVtdXRn?=
 =?utf-8?B?WXNGQjQ2d2tHV2lZUndkZWIxOXNLdWgvK3RxWDcrY0g3OUE2TldOZzVkS3Mz?=
 =?utf-8?B?T0RibjFEeEVyUFJXcExCV3ZtSkcxemROUjcxcUpJNVhOY2ZBRGxMWnhIekFi?=
 =?utf-8?B?U3I5Sks1MXBMeS9Yd3dSZVpMdDVUUGhQK2VZZGZBeURNMTloUm5oY1BldWVl?=
 =?utf-8?B?ck9RcWIzcmhiYzVxTlJieTBKaWpRZEdRM3NIQWVSZXNyejYrWW9hdjcwUFlw?=
 =?utf-8?B?V3ZMSGpaYVhob0t3NUJGTUJvOXluYWpnZ1lTampOWG4wTXVqTFQrRU9WdExH?=
 =?utf-8?B?NVZPdFA0ZThkd3ZCcjVDdjIyWjh6ZUVCdEpTVzNZVGVITEhaOGtXTExiM056?=
 =?utf-8?B?SjhzOWtuVjRxSlp3ZzhWSWtwQ3loREFCUys4UWNmYjREQXdUYUNsUEwrT3VW?=
 =?utf-8?B?NWpveE1oby9WR1hmYXQzMXJzVDVRZHdHd1ZpRkloK1YvSFlHcHJYMnBNV2oy?=
 =?utf-8?B?QmI1Wi9uZm05N3ROU0tDZnYwbzlPcU9ZTVBPeDNJeHlXeXZHbzdIZjkrdjNO?=
 =?utf-8?B?TGxhOFFua1dyT05NWWs3UThvU2lDZzRnTzJ2RFB0dmZrZ3d5cExscTYra3Rm?=
 =?utf-8?B?VDhkRnBGU1g1K1dML3JXWEVlVU9YbkhOVFpmSjkxMmZ0Zk44Wjh1a050SHJs?=
 =?utf-8?B?VVdadWI2N3JCSDFQeTQ4ZmtFYnNnQ3Q2bG0xSWthQmZPRzQ1KzQvS0tWcmVV?=
 =?utf-8?B?NEpyU3hlaFJLWDR3MEdiaWtObUQ3dXE0aC9WQklHRHIzb3NLa3J0QmtqS2pP?=
 =?utf-8?B?Wkw2QkkxMW5aL2lnbXc0TlFKWmg2a1dyR29lMHNjbERiMDVRNnFNclN5MWZN?=
 =?utf-8?B?TXNRd1pjbWsyWDNNeEN1Y1NZOGE1dGh5clRUWnFtQlVXNVZjWml0VHNJQUJl?=
 =?utf-8?B?aFVuWnR0a2lzSGFqU0lIU0dmcllxZ0FsYzZrVXY4dnN0OXlDbU50VVllRWUx?=
 =?utf-8?B?ZE9IekRuWnQ5NDVWUnJFT3R1OEZENHA4WDAyRUd6QUU2cWpBakdzTEprVkZz?=
 =?utf-8?B?WkFVK3FScDVRdXFZZzdUU2hLc0JIQUZQM2lqT1hFbVp6TnNNdGovOXI4d1Y1?=
 =?utf-8?B?aCsxZGZIOXdWOEZuUlNQZTZkVTFLWmdHaFZGRTZJRVFpd0s2bWhDcjA1RVZX?=
 =?utf-8?B?dHZ6M3VmOUkxMU5Qamc5OHVFSXMxdGFHNjBPdnZNcW84L21QbThPeXMyN3J5?=
 =?utf-8?B?cXUzdUxzd2p3OEdJRlJxNWg3eUszcHBKdW1UeVRQSXR6TVZsanhwK3I0blVZ?=
 =?utf-8?B?b0pwOHN4Tms2TXQxNDM2clRYc1IxRWFZN0NsN3U4ZWFMZ1pxWjZ1L0JIZkF2?=
 =?utf-8?B?cnMrYTBzdnRHdWpCVXBFdmtnRElXSWxGL3JVbk11dDFvdjJnZlNvNnFkWGNS?=
 =?utf-8?B?K1ZjamtjZ09MQmxrWXdWMm81bHZUY21HSkRDbEkwSnBPTDA3b0I4R1lOeFhP?=
 =?utf-8?B?VTNSdm0vSlZaZVduVmhTcnFOakZZc3UvOGxYeUJTcEdSc2orWFhCeklyS2NP?=
 =?utf-8?B?YStuNzZzZENiK2RnSWpkWXkxa2pXcFpWU3FsTmVVQnZlYlNTV05lcC9XRHZG?=
 =?utf-8?B?eE9sQ0haOE1mWWNjcEZ0MW5OdEdpZVpVd2hRemJoWUJ5bXBLRnVIZ1dnK0lt?=
 =?utf-8?B?L3B5NnZxQlNtN0F4eEVFVnJCVWppdGR5YVhZQWphV2ZqN2lFREMwWEVta05w?=
 =?utf-8?B?SzIwSXpvRkg5ZnVDVXRleGNReWR4ekFuVzZpc3lVdzFxd2JlYmh6R09SaHE0?=
 =?utf-8?B?UTgvVC9ZdjB6SWtVVTlTMGduS2RXSm4xZTFsQjJLbjh1QllQMGdBK04rdWZB?=
 =?utf-8?B?cUdyZVlPUVplWllORVphb3pHVVRnK1lDVnd2aHlhRFdwV3hiNDdrN3MrNXdi?=
 =?utf-8?B?cDJKYURYbmtnQ3RjczduSmdnUktBSXpjS1ZvR1dZYUUrUkFHcTdtMEVoT2tH?=
 =?utf-8?B?T0VtejZaaHpua2UzeEZoRGsvNkdCYy81VWdSbHZKUml1SVpCck5KUzhRR2Fy?=
 =?utf-8?B?bklpcGx4endCL3Zkd1hkVUZpNE10eG9mZnN4OWJhcDA5am9ubUd4Zz09?=
X-Exchange-RoutingPolicyChecked: oOfCNX9eVP71IC2yiTpdtEGfMq4J/t+iYPJigT5ZRQruTKJut9n9IFrX+BIfgDMyayy8y0chWseUaz3qqCAgrRmkWdhwq2c2T5zKG46marWUwzieyHqPlvbrikTaysh9I0ZhDYI4YMGwjNMgq8eh+8Ibx27yYjXhNAeUnjz7vB08EFxyYhCvlho43o58a7/5cdAaS1sgOizCR2M6eEaU4Oyq+uqplVhVv7huoxgQCXCxnaBem/okY19EHA4atl1WR2iuTe6rEhffYjiJFXz1AV4fRzKibOCGYGv9ofX0mMjSKDdzlKlqCwlsC081aFl2vyKJWM8YZmhUatJF4KOwyw==
X-MS-Exchange-CrossTenant-Network-Message-Id: fe513c59-846d-4296-f060-08df50919f0d
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:30:47.9675
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9TBJq2cUukH8FRGKYPorpfCjvUW48ultLsY1jPP+bQXXRI2D084RWZqNIC5ZS4HFuc/jIpnn5v1WGXQJ2Iz4rQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4551
X-OriginatorOrg: intel.com


On 02-12-2026 18:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe/hwmon: unsupported TjMax PCODE read in
>    xe_hwmon_suspend()
> - [Low] drm/xe/hwmon: tjmax_fan_control_enable lost when !CONFIG_HWMON
> --
>
> commit 240231fa4007880cdb7d39faae47263adccfe2fa
> Author: Karthik Poosa <karthik.poosa@intel.com>
>
> drm/xe/hwmon: Restore fan user tables after resume
>
> This commit saves and restores active manual and full-speed fan user tables
> and the TjMax fan control state across system suspend, runtime D3cold, and
> FLR.
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 7cb7fefae1b8f..2fd6c2c50f2c1 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> [ ... ]
>
>> @@ -2931,4 +2949,131 @@ void xe_hwmon_unregister(struct xe_device *xe)
>>   	hwmon_device_unregister(xe->hwmon->hwmon_dev);
>>   	xe->hwmon = NULL;
>>   }
>> +
>> +/**
>> + * xe_hwmon_suspend - Save hwmon state before suspend
>> + * @xe: xe device instance
>> + * @runtime: true for runtime suspend, false for system suspend or FLR prepare
>> + *
>> + * Save any hwmon runtime state that must survive PM suspend transitions.
>> + */
>> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
>> +{
>> +	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
>> +	int fan;
>> +
>> +	if (!hwmon || !xe->info.has_fan_control)
>> +		return;
>> +
>> +	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
>> +	if (runtime && !xe->d3cold.allowed) {
>> +		xe_dbg(xe, "d3cold not allowed, skipping fan state snapshot\n");
>> +		return;
>> +	}
>> +
>> +	guard(mutex)(&hwmon->hwmon_lock);
>> +
>> +	if (!runtime || xe->d3cold.allowed) {
>> +		u32 val = 0;
>> +		int ret;
>> +
>> +		hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
>> +
>> +		ret = xe_pcode_read(xe_device_get_root_tile(xe),
>> +				    PCODE_MBOX(FAN_SPEED_CONTROL,
>> +					       FSC_READ_TJMAX_FAN_CONTROL_MODE, 0),
>> +				    &val, NULL);
>> +		if (ret) {
>> +			xe_warn(xe, "failed to save fan tjmax control, ret=%d\n", ret);
> [Severity: Medium]
> Does xe_hwmon_suspend() issue an unsupported FSC_READ_TJMAX_FAN_CONTROL_MODE
> PCODE read on XE_DG2 and on devices without late-bound TjMax fan-control
> firmware?

with xe->info.has_fan_control explicitly used for fan control support, 
this wont be an issue,

then DG2 will have

.has_fan=true,

.has_fan_control=false,

>
> dg2_desc sets has_fan_control = true for MMIO fan speed reads, while the
> other FAN_SPEED_CONTROL PCODE helpers in xe_hwmon.c
> (xe_hwmon_get_fan_enable_mask() and xe_hwmon_read_fan_control_info())
> explicitly skip XE_DG2.  In addition, fan_control_attr_group in
> drivers/gpu/drm/xe/xe_device_sysfs.c notes that
> FSC_READ_TJMAX_FAN_CONTROL_MODE may only be supported after fan-control
> late binding.  Issuing this command unconditionally on every system
> suspend, runtime D3cold suspend, and FLR logs a PCODE mailbox error and an
> xe_warn() whenever the platform or firmware does not support it.
same fix as above
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
>> index e67e0134f02a5..50874b6b6527a 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.h
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.h
>> @@ -13,9 +13,13 @@ struct xe_device;
>>   #if IS_REACHABLE(CONFIG_HWMON)
>>   int xe_hwmon_register(struct xe_device *xe);
>>   void xe_hwmon_unregister(struct xe_device *xe);
>> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
>> +void xe_hwmon_resume(struct xe_device *xe, bool runtime);
>>   #else
>>   static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
>>   static inline void xe_hwmon_unregister(struct xe_device *xe) { }
>> +static inline void xe_hwmon_suspend(struct xe_device *xe, bool runtime) {}
>> +static inline void xe_hwmon_resume(struct xe_device *xe, bool runtime) {}
>>   #endif
> [Severity: Low]
> Will tjmax_fan_control_enable lose its state across suspend, runtime
> D3cold, and FLR when !IS_REACHABLE(CONFIG_HWMON)?
>
> xe_device_sysfs_init() registers fan_control_attr_group on the PCI device
> regardless of CONFIG_HWMON, but the save and restore logic for
> tjmax_fan_control_enable lives in xe_hwmon_suspend() and
> xe_hwmon_resume(), which compile to no-ops when CONFIG_HWMON is not
> reachable.

yes, that is expected as it is controlled through hwmon.

we could create the attributes only if hwmon is enabled.


@@ -256,7 +256,9 @@ tjmax_fan_control_enable_store(struct device *dev, 
struct device_attribute *attr

static DEVICE_ATTR_RW(tjmax_fan_control_enable);

static struct attribute *fan_control_attrs[] = {
+#if IS_REACHABLE(CONFIG_HWMON)
&dev_attr_tjmax_fan_control_enable.attr,
+#endif
         NULL
};
