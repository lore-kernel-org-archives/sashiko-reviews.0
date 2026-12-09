Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796839565;
	b=38Pjqp5gECeHNx7JTWkwd8zDw+yUoLjmujFDqmZE17RdY6SEXxFEBkSZLMvaY4ZiaDuF
	 KvKXz8SRErC6tW+YEewj0wiva2tJRER4P73UlMHcZII5W7Go3OEXw8ArQls62X53W/OzY
	 FQ4jFzLUqtHCNL9NWHjtFbHTt8pM30FyPbsOZM/1UOwMILuE8qWl1i/rAtQTQZESxEFRL
	 Esy+MGAtcyXbSyo4yxbN8Qbi89OF6Z33RdWjqUeNyeQAvMT8aI+5teQSy1MblJsmxQcHh
	 Norw7kiLiPvGx64SMPLdjCwxLlM7BT46IUGfm7+uXY6q5AALx9Pc+4TVDNHRgcwQZCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 Reply-To:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:Organization:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=NIk7o638uqgtSJmEfyah1XQsDAKfi4YNMcIPRJ4pphg=;
	b=BfBUzXoBXHAA0TfCwm6XKQMMF3LdG2Htwy7AjO0K7xU6f7VdK/CEiT+GGhcLBeKUP+/z
	 /89KMI1Gjyko0/+qRloPFvKlH5wsgpmmGMYVeFvywI/AcD1C6oH9oL1rVud4BnozEubNM
	 uzFY5w6ZD/5v2RKC7CGVbthnEpIihgwq95XaWHebnbuWSsp5Vz0lFPI8Q6t03fjWK3smb
	 vwfKhX5TtNccZXrJqNhdfklDCQtuQaIdj8VgbIjuls0HyisjDm5y9xQSFqIwnnbvQqPaC
	 kbCEvuyS6rR2maazBdmJ/V7bQ/p477A4ZErVKvbowNP5DT7GPDgZNUPeVGTWd5ks2QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m8vwW3u5;
	arc=fail smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB4E606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 18:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m8vwW3u5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796839564; x=1828375564;
  h=date:from:to:cc:subject:message-id:reply-to:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=NIk7o638uqgtSJmEfyah1XQsDAKfi4YNMcIPRJ4pphg=;
  b=m8vwW3u5Y6DFhzy3n/jISPdV7sZ0YOPtcL1d6diqyobeCboTiT3dpQGG
   Jp4Ih+KeJZ0zoiR23pWiX/5lL7IaOuWE8O4kFIUUkr58olhLNxLf+ZCC2
   +jGoB98hDX8zWH4Ms5jwT+5dxNkN53ct91dgbsLiJ4TMcxNlUhpUMV/WG
   zVaeoh8q6ZYEjdZpLlqZttfAXxHh03HT8NS4yABHCoKOw83sV0GM8acY/
   vYAKJuEnh/gO3ij02H3/aBZtfxTUFimP1sjG9uCs6qX+BuKqV/RWW2EQa
   lUgxrwxOv7o1k5GbNp/cD6f6QUxFt34s284xm5B+/xo28z1m7K+qIXEav
   Q==;
X-CSE-ConnectionGUID: VdBHH+6lQMunbHQOJ65wrA==
X-CSE-MsgGUID: aCM5KzXPTb6sTkENEFn2tA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5807939"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5807939"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 10:05:58 -0800
X-CSE-ConnectionGUID: oo5La9wiT2m9galzf2/IMw==
X-CSE-MsgGUID: eBVARDUNSy2kah5hWcZPBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17291103"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 10:05:58 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:05:57 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 10:05:57 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.42) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 10:05:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s750y5OwM//zFbX7qlgzJdb5jp/yxjQ/7zckWCOsO3YdG+ADM5M/LUDvyXck+anmdUcAD5T2Cyimltsxla5F3UQTEHWwjObwz3pvr48wEcaVnCM/Adv/MBVrp3SYpy8yfURVVPYbgjXhIbUVuD0QzlNrLWT0itTbaJljQVL+M9mvNeTc186UFTHSl95d6Ngmu23picaXk+azK7sKlv9sRhCgv5tCzGZhb4n2BlpHl+xYy2/FeLyOUUol1uP0RlrAuYZvy5iQ8zesp5vjUuR3P03Xt6iOsELt8b0w1y08v6Cyp8Cyk0XT5eulmERxUlrNcgKsXCY39EQfNqSCJqKSng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sgRYk0FXJx0f8XLZTvcARWcmbh0LTIyH2fXpGr9nu7s=;
 b=N8sJAik2itI4ddp/GnfZjeO4wKx+RdQqUoq/Le3+r0yth74tbSVoqGLkpw+Y7xpbhFGWjhmJt0xM8diUmDFUi2Oa8Er8Ergh9RnNePSTQx+pf8fZHGyt4rHXCSB3m7/UYnNlYqoP+noYkxOYziipLCYvW+eC3sLRxSGyMLx+WN1n26TWtkjgUg0LvTE1C4dqOXbYyX8kIjrGo8xJbCCRAYFuWlE157CmXtTVJBFXwRqmFVs+9/tgCNJwNRRkOJEx3hidkKeKxlMiV4pgvIgJZhi1NdwGLiRVXa/OJln2rdm8dOz2YPx1A3jQXn4EPk5zdQRyAWUjMhmqYeVArJhcjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by SN7PR11MB7539.namprd11.prod.outlook.com (2603:10b6:806:343::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:05:53 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 18:05:53 +0000
Date: Wed, 9 Dec 2026 20:05:35 +0200
From: Imre Deak <imre.deak@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 13/13] drm/i915/ddi_mgr: Enable dynamic DDI allocation
 at load
Message-ID: <axmYb4IFmLhk1p5u@ideak-desk.lan>
Reply-To: <imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-14-imre.deak@intel.com>
 <sashiko-outbox-255414@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-255414@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GVX0EPF0009E2E7.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::40b) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|SN7PR11MB7539:EE_
X-MS-Office365-Filtering-Correlation-Id: ec92998c-0209-420e-d0bc-08df561f10cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|261022105027099003|10067099003|261028144727099003|261009223027099003|261102123227099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|18002099003|22082099003|11063799006|4143699003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: ngDfSvYj1CO097uSCI59wEiUfw+Yqce/+t52+9K/PKgIC2+Jk4Q5m9gPQo7YduUv0mlj2oYXpRvAOidxa4LYXUN1K63Jo1nsaAL4Q55/za11XbVrCB6G36tD7CLW1YSUgKYs/f511zS5C4SL/r87IZGNBpVpTxYWoWpKwCds1zyNnjE+H5XLX7HwG1gKGAxvfhn7XG7F9pwbfBG6cBUUzQHlxj/co8aTjLCHEMH+Zz4/TUf1EvFj7TVHwqK5YxMJn7OmCQXxABhr519SURMxS5jWq8EvuzfuGbN05qCOQZE3TQ/evaNZT0TJlemOboIoMDwh4dqd3f+MxEtLK150Sw3M2jppaqVZ2bHyXqD76UbqLfYreCFhwdJb581vQc5wl+yHB6REE7eGVJP9ZOLKaRxLQWL3hkjaDmJLyEBvrZ85tZBPoAYkFyCEey33G87LNMh1iHhTwSWE0Cy20orgw9veIqd4ywy61M9NIlVwrSQriKGqlhJ4Vxf4zpTgktnQq2BenRLuj77VXDkrakAUFqU9SMnqY3yunZ3dcGhqgGZy/DSkuyIEJIjGKGP5Yc3deklEn5TcpzdTmkYZ3qE6c2mBvhhCE9NLQakpbAtUW88=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(261022105027099003)(10067099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(11063799006)(4143699003)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?qfxRHG1zfJlzQgsW9IqHgR6ijFjF5Ev6R3xYB3i3zdzwKvU/vOHJr8+am8?=
 =?iso-8859-1?Q?KBAcn0Pwv0lu73Lc1SKITHuaeNtGDyC1rO62RwoFGxdVi3YXmzDn+whaZy?=
 =?iso-8859-1?Q?JlGcD6S4mC+/D4nY40cWpsoMLMPaSILO47BjS6yAnIL021QgTpzfXkXzgJ?=
 =?iso-8859-1?Q?RzirzR+yX5Ny1Ar9SYSdjTjaYiklfZZ2JB24FLOyztAFHhgcOXJB/FYFdF?=
 =?iso-8859-1?Q?Kqy+/u6XrweBdZeA5qJNETH7rd8b+9ZRJqnIDSvBSMsOJ/vFhSYaG8v9nT?=
 =?iso-8859-1?Q?sisRIrE8Av7VsEA1j3r9QYE9aIL/pTWvGs+hYRcIs24sgeWHsNQ7mwx9Tp?=
 =?iso-8859-1?Q?4uYLivU9tDZ/x+WtYOHRNV6OHr1F6o02+Zd9Y4zmVBGx4KpE2Sb0KC2Sgx?=
 =?iso-8859-1?Q?7Xgh8+/BDaGdYlKFl4A75zcfnBMVu5zLQQPS3K6ZKUgQP+f5BLJsyiowrA?=
 =?iso-8859-1?Q?7TiqfMXx6uzS2MDJxtbJ6yV5bBunWRu09Ipgc93FB4Hv8bng5ojo/7ZtAv?=
 =?iso-8859-1?Q?Vh//poDD8+bYBEUS4yQVOgRLmv6JRNytkQfAyoAa0Y1EBpWpqPWuqfGY1e?=
 =?iso-8859-1?Q?X6Wxnp77rgLIaH8pwE6gpD2VURwSPTVoVuOk6YYGD9liAtM+wDMkqKfSDC?=
 =?iso-8859-1?Q?Uxw6IrOf7byA6CbF+33iwwarpe6t0RihLqMw4YDDg8En2+hZyBUEcnttlP?=
 =?iso-8859-1?Q?chEuxBueBt7a8tlH+1ByIOrnwaXADs/Yf6W85tMX0T8E1JytRGNkUIjArk?=
 =?iso-8859-1?Q?5+Zpd4IhHVpvWMNo7ME217r2yKmpXDQ2b5iPHDcSRepI0V71oUfLmcwZSy?=
 =?iso-8859-1?Q?R3wPG3uUA/T1grAJmfolVu2HLnRrc+Zd7Ysb8CEjP45bu/MUg9cFueQm6o?=
 =?iso-8859-1?Q?nDtk1OxZPHE9tiKcn7BR9B5/Wp7+d15/+8cx3+wYC/qed3vGIosMvswU0s?=
 =?iso-8859-1?Q?irjTU07QtU4mt+sfi7ptS6uLtzjlUpREAvaauL3NmqmsM8OCq/uiU/rHBY?=
 =?iso-8859-1?Q?fZyom5Y4X56TjfHd5d57PgIZPckFayXrXcOWi2GVRppmyeerdKl0HAr035?=
 =?iso-8859-1?Q?E/UT/ca4jROjcTchq12d7LUtj4H2U1R3f6Ap4y4X+h+qcvgEu36Y308sZh?=
 =?iso-8859-1?Q?0NXi4nCGHM3taSNlWjRUfkIerDxSRSlOLBEJqU7baDkVe3RNVvV7GQiRB7?=
 =?iso-8859-1?Q?NYL0lz3kfjs6k7Sq9kIhTADSxVwYEcu2dI/TjUS2H6+7O+kPF3SEqej0yO?=
 =?iso-8859-1?Q?t1R34J9pSWrc9Vtq4oQRKFQiCx4XKRYGoY4R/vuKfvL+cMn2fybAp8spa/?=
 =?iso-8859-1?Q?Qy+rZDMaBQGxC/ItmMiZJMITLPY+MwwpfBLAnJF/dJI0bctxMjHUCvTg/E?=
 =?iso-8859-1?Q?aRv0xsQWoGbB0dNgDKqHXnmv+97rYtYey/PEGjgyoe49V2JJK2y4kY6Prd?=
 =?iso-8859-1?Q?hTX/uAfoWrKkQEYx6DwKonh6s7/G3b3T2w4qpdQovRx6JoxnYhEJLn7XEh?=
 =?iso-8859-1?Q?JmKZh7l1uOQjhMG2xd6kOJ/qPUWvL0QGP5i6VnCJHzM4ivP6Xs3u3lCtyT?=
 =?iso-8859-1?Q?PIKwZtJXolLyzRxqTDSX/BvtZcCVwieKLnCC+C+jg+8rcNw3usiLX+0nB0?=
 =?iso-8859-1?Q?S7La9HaeIenV05KdayN0pa8OxQMzssyB/gv56XJ1wohiXyB/qG9xaKli2E?=
 =?iso-8859-1?Q?kFOJovPaiagwXwfec/iTyUEQurAWzDMj6QAMh4Ma3fSjVPj/M4o6J2T7YP?=
 =?iso-8859-1?Q?I4J7l1GLQfD1wHm4R0Gy4q4TQ24GuOg+pKgjgViXn6Zla7buYTMR9EYKVP?=
 =?iso-8859-1?Q?YC5p7W4KLg=3D=3D?=
X-Exchange-RoutingPolicyChecked: Fo+l9EACZPxOqRBSwYRjs3z41srv2MVtpo/gR/MagoWkN7uBeSaOFQItEtM7Qh+fMyZovbIYyXOTBOPWKwEjwfBF5L15goRTwOeFNP0hV2pA3bleyWUx6gFQG8QyW7uE/iLbSF9t3h+eYVFuMUEtJi6ZIKfImsZYdZ4YXDbtU2mRbbzF/837Z744PzreCUsLeq9uyMrNfdAezZrUPuxS/xPxhP3K1aw/CH2Og9B1CeUnjN+zc6ATL1jiU8+mlgsLN+pVHzIBoXKaBxLFX9+9KSoZaRmZ+k9/YEwz4P91mvhJSknPQ4elvJMqMQx72XapH07lofggohnYzNiLjhou5w==
X-MS-Exchange-CrossTenant-Network-Message-Id: ec92998c-0209-420e-d0bc-08df561f10cc
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:05:53.7706
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +J01Fxrgl6V/Z8qchQpUSh5bVVXkYv9qEaUBhqYwbSKeQpvYLW9DLTIDLfGi2EbKgXC9/s/qREBrXDQQoxAPeg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7539
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 11:48:45PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/i915/ddi_mgr: commit message misstates resume and GMBUS
>   changes
> --
> 
> commit 7cebc27e43bd0d9bed8e51312d1d78d3d3c80b43
> Author: Imre Deak <imre.deak@intel.com>
> 
> drm/i915/ddi_mgr: Enable dynamic DDI allocation at load
> 
> This commit calls intel_ddi_mgr_init() during display driver probe in
> intel_display_driver_probe_nogem().
> 
> > Initialize and enable the DDI manager before GMBUS and output setup so
> > legacy DDI allocations and HPD source mappings are ready when adapters
> > and encoders are created. Reconfigure the DDI assignments and encoder
> > mappings during system resume.
> 
> [Severity: Low]
> Does this paragraph accurately describe what the patch changes?
> 
> This patch only adds the intel_ddi_mgr_init() call in
> intel_display_driver_probe_nogem().  The system resume reconfiguration
> via intel_ddi_mgr_resume() was already added in commit
> "drm/i915/ddi_mgr: Handle DDI pool system suspend and resume".

The commit log describes what enabling the DDI manager does, including
the system resume steps added by the previous patch. Will make this
clearer in the commit log.

> Also, intel_gmbus_setup() does not consult display->ddi_mgr; DDI pool DDC
> proxy adapters are created later during intel_setup_outputs().

Yes, intel_gmbus_setup() depended on the DDI manager setup only in v1,
not in this version where instead of DDI GMBUS adapters, DDC proxies are
created during output setup. Will move intel_ddi_mgr_init() after
intel_gmbus_setup().

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207192418.1584765-1-imre.deak@intel.com?part=13
