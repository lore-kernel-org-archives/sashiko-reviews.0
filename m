Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796170758;
	b=bUJ28m+5xb9xZ33kIt/L50WcVsMrff/5tO+qfYU5JrzoOG+B9qafCjaJLzOZ3OAtk8ld
	 GxefAgMnLms1r1a4+E838+cFWNtY7dGJDSIzgGVIezNEWRpUlhcXaG5DFjBiJo2PuMr/7
	 m30RLNuNzYFHvTWZxxZdw4LFtAcJ8fwidHXge2KMJZ2iFGGNKQq+ZD7vsY2zsmTDG0b0T
	 rhTASbvbhNb55fE6D6XHRlzRx9f+2hxc7NFlhtmPHa6Tg8gYE+BQpcbextfNd7VsmpFUu
	 ygsqy4QmTID2H/OB1k/JMM6VQZJxijhGj/DU/EG0K+Tp+jISZ9096wVxek/Ih0TnRUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170758;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:Subject:Thread-Topic:Thread-Index:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=ZeTgNMgNLOgOQg65yWrfDkfEcS/f420xnCpnhw75yx8=;
	b=KMeZ/R9cRebKzo4yFGcf1affTjoSPL+CYApJh3m6vNeLP1/LMbzAgw2L+Uvb2g7rvKLA
	 eLwIwm6z93XO0etM+RB4tvenZqlXPOq1QefBF5UFIbMpxNKj/ifp1hqTI9GwHivTrFbj/
	 7kXtMgar3orzG9AiYRhoHegi+pV1fSl/T0yisyBwC5S4XPdU32Bz63bQhZWp8MxD+T3cT
	 L0X6LvUIE7zPzr6fmjm/U3UQ/rDsOU4G2KJ0yoT2/hGX2/J/xYMv+hcZMD+i05pd81Deb
	 VCuSKeNVzcsJA6HC0XWa/QpS5x4uoLL8plKCrbKpGCZ5SvZKbNJcPka7m/CjXsI1BQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FjiphrJH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF177606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  2 Dec 2026 00:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF177606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FjiphrJH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796170758; x=1827706758;
  h=from:to:subject:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=ZeTgNMgNLOgOQg65yWrfDkfEcS/f420xnCpnhw75yx8=;
  b=FjiphrJHDfOpkYixCJ9cjnkFeGx7qL7+vMs52expaG9/CAJcX0enK4nX
   XZGE9dNpb2cPcWZpiUKsxt93RiU+6dl1SydIstbzVAdrQAHi0/hke4QxN
   +4CXJKpd05GNePVfJ9DYvgzmdwkArICRMavw1616dkchkUc2uQWHCNJzS
   CKoHwVdWyfy7eQ5sbTZnoLaVhqp9Rhjft/YpWqm2ViUhPOvFoPi/G8aDw
   3S+lVicIRS+SsDgljeqpKeMkzs264+xZlbV3xSV3q7RAUGalu9kKDyT15
   JXaGtjK4j7l/M0zlPG/FMiogUaLVZxOjomRwGUDkibNwpMEXhY76Ymx0f
   A==;
X-CSE-ConnectionGUID: P5cC3nWRTSm4tV0gKlx0+A==
X-CSE-MsgGUID: LesO9XrARRelEA030h8p7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5013443"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5013443"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 16:18:57 -0800
X-CSE-ConnectionGUID: kS8XRynGSqyaDfh8Rzz03g==
X-CSE-MsgGUID: gZpJia0NSM6yht5dYoFegw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13872774"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 16:18:57 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 16:18:56 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 16:18:56 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.0) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 16:18:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g3ogH8T4QI/fLB3AvUTYS2MB20WkhQ06uWzXn1m7jy0MJz0oxbAkBiersA34uThRN57bBT+biWTtqpdF/6CrGbSkEkCbsFaY3ox8EAsdVT2A0SQ0d7c6nj0Ult9lk3pTyisCT/P9NkPyrirTUo6U+K9pvc1D5jk92nuZOuYjItZz2NEXIPAdTUTHgF9n721ujOq7W5S1Esn0DA+ixDwMnWUtxCRag6XDEQgy558/kjwpi+pTAqF4p3DQ7nhIeZYJ+VigRw1gcZ2AxUgYtLyC90u//cnVUfd7nhHxqyY6sYQu1AfH6NESyeaGWdcuGZasBoOeaXXuF+lqhvj2VlGw9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZeTgNMgNLOgOQg65yWrfDkfEcS/f420xnCpnhw75yx8=;
 b=HV2zoqtZGAxxD8pz7IhX4i+KqZ7nn/RU7RPTniyScT7EGKO678yyG4rznCz19Tb7DBZJz1Ozf0c3GkiwIZdEmMjZppQw+qyUcy3MrPy1TYsAKQHr4UX/ZIRBEy5rZNT7UvALdiqY4gr9CTKJhCAEprNWDzrBzNaeoeDIA5vMo3YGCKgYskSjXx4jOUqVroCPUHj7Luqu/Rqr5XR0oMDerGuybfxGxMhXjMMYRxig1LgLDIWqiUWZAWwyLKaTU1ct0WOhfE5sHHLBWOubT3a3NxlZMC1PZrTNawKhFSC7bJESitmrbBbbdULzvPUp9xDDDPhDMFa3aEMZfW1w1dcbPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB013943.namprd11.prod.outlook.com
 (2603:10b6:208:548::8) by LV2PR11MB900551.namprd11.prod.outlook.com
 (2603:10b6:408:424::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 00:18:54 +0000
Received: from IA3PR11MB013943.namprd11.prod.outlook.com
 ([fe80::1766:4eec:eeb0:13c2]) by IA3PR11MB013943.namprd11.prod.outlook.com
 ([fe80::1766:4eec:eeb0:13c2%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 00:18:54 +0000
From: "Bai, Zongyao" <zongyao.bai@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [RESEND PATCH v3 2/3] drm/xe/forcewake: flush delayed release at
 power and teardown boundaries
Thread-Topic: [RESEND PATCH v3 2/3] drm/xe/forcewake: flush delayed release at
 power and teardown boundaries
Thread-Index: AQHdgejPPSh9Ajk58UifhDQzPlbeLrdI0nOAgAAOilA=
Date: Wed, 2 Dec 2026 00:18:54 +0000
Message-ID: <IA3PR11MB013943985E300CE17464A568ECE04C2@IA3PR11MB013943.namprd11.prod.outlook.com>
References: <20261201230744.680448-1-zongyao.bai@intel.com>
 <20261201230744.680448-3-zongyao.bai@intel.com>
 <sashiko-outbox-244380@kernel.org>
In-Reply-To: <sashiko-outbox-244380@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB013943:EE_|LV2PR11MB900551:EE_
x-ms-office365-filtering-correlation-id: 7e52c100-b620-423a-6f09-08df5009d984
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|5023799004|11063799006|4143699003|18002099003|6133799003;
x-microsoft-antispam-message-info: jv2dh1HYXzl8vTbREAu5Exy1yKyVxLUM8hfcH2jpy50LGc4pAJykarKTRl2GGIOHK+enGkFBdjLUZh2lA+MR8sHZtWIyivSynuGUM+J50vJ7FzRwffS1y9Pcacd4WemyaT4SDzyuuXWmQWRRoDhMeriyQLcGsJExQo1ujv5WcwD2dJZ2GfVe1rlmXSB/59taiad6GQZNS0zfCBZTreNjeU7zF4J1EKuO/Toq4c0BwDWTNEIZe6BcGVU5zNUOER1ztvtWYe7E+iZ0i1dkcmtz2ywOEymSwBCCFpWoL6zzD5tHRuhkBwzTodkP3RU5dKOZcmahvI+FFTNJhp0/Al6IvuPXreR7sjGzDBefYO5hxJy7ksiexqIPMzkEcOy4mHBBFXwJqnm1JZROno3Y6KDYUu2dN5Ms6YgB6XLwl6vCaKNrNLpyX3+408Ym9qeuj9fwYuX9eKqeD8OXpE4uha8LnjRSbPOSNaEcm8kplj2OvEvUsYn52GM4s+Xnth5d3Dl5MQSi2UYjEb5eLs8J7S8UOLOQdPSMRJ5HIW7HogmOPxrQzhwjjU9uuA1H9OgMpxDAMOU9IyaTm3XT044R4aZf/O1kn9cj8EeUlxR7iSP516VxF4BIuVmdJUocQ56bjkxDko+IrLVDkdghrGTqWmi0+1t3J3AJ89Fzg/NWgpb+CjU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB013943.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VTVhL1YzLzdVV0dEc3dDbEJZMVROcS8vUENCeXB5eGsyRXhKSVcva2txYXA3?=
 =?utf-8?B?TG9idmRGSEwzMENGNzR5bEk4VUtrSFlCemJKczVyaTA4Z1dYR3ZFYkFTK3ZM?=
 =?utf-8?B?Ry9Cd1VlWEptVU5CUjc4SlBFQVJzWDM1RVhsdmhhSFI1ZWlPQmdYNjE0NElj?=
 =?utf-8?B?Z09nditLMHI4STk5UWR5eWgreTFaMTVOWEgzUFowbVdzOTdHTklsVW5YMXk4?=
 =?utf-8?B?SEhzajJ6bnh6M1MrMElHdUFTczd0bldqRkRIWHczVEVhUXNLNnNMeFNtdkxj?=
 =?utf-8?B?SCtlbFFnUVdCT21oUE5EeWdlTHE4SGFzcW1wazlQYjdkOVNlV2xvZVdoaDFr?=
 =?utf-8?B?bWdVUU4zc3YyMmpsRTBTTU5UT0orWXczamVoTmVtdUVFUUt1MGdRbDBEQlI4?=
 =?utf-8?B?MStZSEkrWm4yZkhld0c1R1hma2VNbE9ZZUw2Q21HRno0T3lJaGs4Zk1xaldX?=
 =?utf-8?B?Wjl3cU92S0M4VHZOaW8yYmg3QmNCWVZlZWhNVXprWE5NVDkzNHhFZkZYRHpF?=
 =?utf-8?B?Z1hDTjR6Uk0zdnowSUpMdEk0TWJTNE8yYlNQODJjaDlxRUhaamxOaENueUtF?=
 =?utf-8?B?T2ZBejN2cUlrWEhScStXdVVtSXZaRGd4OHlJOUhJV0d5RnVodlF2eGhBTE9o?=
 =?utf-8?B?TEpONStYU2QreExkc3E3TEhCUmkra1RJZEcxbXdUWDJlUnV3SlExTnY0aUQ1?=
 =?utf-8?B?ZVhwbGhaRHFXSGhHdmJZU1BPQmhuM1plek1qWTgzdmpUVEN0YzhmdGRoWCtB?=
 =?utf-8?B?dmdwM2hXRzJWQVJaRGZUYzJPTnVrdzhhaVdCQ1lYdVd1eEQwT3o2eUJPdUx5?=
 =?utf-8?B?ZjdhYy95Ym9kQTJqbGVEdW5ScjBKQkJwM21jaGl3dHB4NWJUb1ZMcEVUdGly?=
 =?utf-8?B?SHZ3QUN1b0ZnSFpaS3RWcDE5VkQyNDBpZW5GVHY2ckQyUGcrdGkxd0Fta2V1?=
 =?utf-8?B?dGkveHd4TGJCT0hwWmNsZkY5enl2OCtIdEFJMWQvZUZyM3JLaXZFNUkzY3B5?=
 =?utf-8?B?VXE4cmpIc1dqVkplS2gxSFVUNHFCZE9lc1dDRnB5ZWhGb1VqZXhkTGZ4d25u?=
 =?utf-8?B?emNzMVF2alUreTZpRVRkNk1uaURwY3diYlZKelNVaUJFU3NEekRmeFBrS3ZC?=
 =?utf-8?B?b01hZDlWZEVRdFJtUmpzRkh0VjRIbTJyZmlzWm9wZXZhMk5sOU9NY0RpWmli?=
 =?utf-8?B?clVwd1gwT05XNTNSc2FoZXVnQnNwQm5IM2VRaEEwY3AyRTBGSTNHNzZmdmR0?=
 =?utf-8?B?VEl4TFhPUnlLVEZMc3pmQUwrTm5vMEgzMkEvdWVVcVJzM2ZWWXRpUjkxdTFz?=
 =?utf-8?B?eWtjWnZHYUJsOXhxbjFuNTQ1WG1Ed3I4VVh0UmxpNkVFdXlLaUdqTUttY3o2?=
 =?utf-8?B?Z3JKWnpQSEhYN21sWW5VWnhmZnlKY1J2RW9XdHB0TDB1RFl2OHJVMHp1KzFN?=
 =?utf-8?B?VUpmd1lGbmNVL3ZRK093UVVqZC9UdGhTTzB4bXk5dkhjeDAwQXFHUlJmczFG?=
 =?utf-8?B?MkR4SVJqZTJEUGJkQ3QvdFhnclJHSmRTcFRIN004ZjFVdTZDQUtUelRMUDh4?=
 =?utf-8?B?S2FiOEhBMUNpVEVTYk1XL2IzUHlDZ1NjajNJUVZGalhCK1gxdFlyU1d3cThN?=
 =?utf-8?B?R0ZqREUwcXVUOTZjdStsWmFuL3lBN2JCZ2dwSExONlFoTEhJZmZQM2RURXpK?=
 =?utf-8?B?eXFFOUI5VUtJNTZLNTZ6N2xPbVVERHV0SU5oK2didEVxaEhQN0JuWWFyeHc2?=
 =?utf-8?B?cGZyZzlCRVA3NU1xR3pWR1hCVXNGendpYkEvMmdqYkZlZGNkZDJ1Nk1MTzFP?=
 =?utf-8?B?SEdsYTJVOVJ0SWE2MTlPcndKeGZNTjRJY2ZaanRaNkRVZGtJU1Z5S3dyTzFT?=
 =?utf-8?B?UmpGTTlkWDBJdll6UVA4M2RlVTBpRHV0MlowUUFqdHpORWQ2RWxSdjg1R2gw?=
 =?utf-8?B?Y1MrODd0dlh4eWpReTJaTnoyN3A2RjFFcDBxR2FoMms4emtOYXUvcEgzZlBo?=
 =?utf-8?B?SVZNckFUVVZnU0NhNXEyNVVPUE5qKzBZV3ZxMWl1elhmUTNoTmtyU3lhSkEz?=
 =?utf-8?B?UDV6VmRydTlWNnlEQ3NNRGc2OXdqbWNhSTZaZDZwT1VrYk1yTytXSVQ0WmZN?=
 =?utf-8?B?cGJoZFM2R3RsWHk1MXk5YS9Wem1iYU4xbEhxaklacy9vVUJFa2lsTG9hazZ3?=
 =?utf-8?B?dVd2dW9nemNWZkFTSktGd1dQZGxOZUY0ZCtLcmNoQTQvcmlnRUsrR3JCSTlt?=
 =?utf-8?B?eDZOQWN2VlJ2UFVMdEI4eGhHa1M0M3dGbnJDbnRWbXV0elFVb0wreUF1Qzg5?=
 =?utf-8?B?YTdlaDZyb29LV2Z6eEZqQzUyWXNwdm9hcW55RnB6KzJQRFJBTkdmdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Df/s9nhQHKk3aZjfv16E+Me6mQBUO1s6wYl90Eyi8khqJ396dmw1xpsgsl7XKk7aFqTUvIAmePXdMrpEhMx1BqqbV9GUqPzNeg5afzcKFF5OsLUt8DB1tAhExU1pII9hhlM7ilDyCeehTSVR+o5sX22PmusDd//p6CVeK7VXN6GH6VjPK3tgruZdmhAit5Nl2xC8OFgnn5CMT6UjwsW6fZ7yiN17stgyVM5JYWc/52jwSFays9hRqrShiAk5d7Vbuz5tvbcG95Jq6xnMJZgK5fNimPo99R0Mzsf800UMEIUxaeGNolK2NLY8YfeI+/QJe57eeXQUltFVFwIw5ng61Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB013943.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e52c100-b620-423a-6f09-08df5009d984
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 00:18:54.3949
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uXfFLlNtjL13u1vEnF75UvJcBc43lmOXhvHZHhfs4aFcUtq+ERuw7UsF4MkdeUafzEnu5ZJPqCOrE91pv3260A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB900551
X-OriginatorOrg: intel.com

QSBuZXcgcGF0aCBvZiBGTFIgaXMgbWVyZ2VkIHJlY2VudGx5LiBpdCBza2lwcyB4ZV9ndF9zdXNw
ZW5kKCksIA0Kc28gdGhlIGZsdXNoIGFkZGVkIGhlcmUgZG9lcyBub3QgY292ZXIgaXQuIFRoaXMg
c2VyaWVzIHdhcyBiYXNlZCBvbiBhbiBvbGRlcg0KZHJtLXhlLW5leHQgdGhhdCBkaWQgbm90IGhh
dmUgdGhlIFBDSWUgRkxSIHByZXBhcmUvZG9uZSBwYXRoIHlldCwNCndoaWNoIGlzIHdoeSBpdCB3
YXMgbWlzc2VkLg0KDQpJIHdpbGwgcmViYXNlIG9uIHRoZSBjdXJyZW50IGRybS14ZS1uZXh0IGFu
ZCBmbHVzaCB0aGUgZGVsYXllZA0KcmVsZWFzZSBpbiB4ZV9ndF9mbHJfcHJlcGFyZSgpIGJlZm9y
ZSB0aGUgcmVzZXQsIHdoaWxlIE1NSU8gaXMgc3RpbGwNCmFjY2Vzc2libGUsIHNvIHRoYXQgbm8g
ZG9tYWluIGlzIGxlZnQgaW4gZGVsYXllZF9kb21haW5zIGFjcm9zcyB0aGUNCkZMUi4gSSB3aWxs
IGFsc28gY2hlY2sgdGhhdCBub3RoaW5nIGNhbiBxdWV1ZSBhIG5ldyBkZWxheWVkIHJlbGVhc2UN
CmJldHdlZW4gdGhlIGZsdXNoIGFuZCB4ZV9wY2lfcmVzZXRfZG9uZSgpLg0KDQpUaGlzIHdpbGwg
YmUgaW4gdjQuDQoNClRoYW5rcywNClpvbmd5YW8NCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2Ut
LS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnPg0KPiBTZW50OiBUdWVzZGF5LCBEZWNlbWJlciAxLCAyMDI2IDM6MjUgUE0NCj4gVG86IEJh
aSwgWm9uZ3lhbyA8em9uZ3lhby5iYWlAaW50ZWwuY29tPjsgaW50ZWwteGVAbGlzdHMuZnJlZWRl
c2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUkVTRU5EIFBBVENIIHYzIDIvM10gZHJtL3hlL2Zv
cmNld2FrZTogZmx1c2ggZGVsYXllZCByZWxlYXNlDQo+IGF0IHBvd2VyIGFuZCB0ZWFyZG93biBi
b3VuZGFyaWVzDQo+IA0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtv
IEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbCBpc3N1ZSB0bw0KPiBjb25zaWRlcjoNCj4gLSBb
TWVkaXVtXSBkcm0veGU6IG1pc3NpbmcgeGVfZm9yY2Vfd2FrZV9mbHVzaCgpIGluIHhlX2d0X2Zs
cl9wcmVwYXJlKCkNCj4gICBiZWZvcmUgUENJZSBGTFINCj4gLS0NCj4gDQo+IGNvbW1pdCA5YzUz
OGQ4MTNhZmE3MGUzY2QwZjI1ZTc5ZWVmYjBlNzUxOWE1MTBjDQo+IEF1dGhvcjogWm9uZ3lhbyBC
YWkgPHpvbmd5YW8uYmFpQGludGVsLmNvbT4NCj4gDQo+IGRybS94ZS9mb3JjZXdha2U6IGZsdXNo
IGRlbGF5ZWQgcmVsZWFzZSBhdCBwb3dlciBhbmQgdGVhcmRvd24gYm91bmRhcmllcw0KPiANCj4g
VGhpcyBjb21taXQgYWRkcyB4ZV9mb3JjZV93YWtlX2ZsdXNoKCkgYW5kIHhlX2ZvcmNlX3dha2Vf
c3RvcCgpIHRvIGNhbmNlbA0KPiBkZWxheWVkIGZvcmNld2FrZSByZWxlYXNlcyBhbmQgcHV0IGhl
bGQgZG9tYWlucyB0byBzbGVlcCBhY3Jvc3Mgc3VzcGVuZCwNCj4gc2h1dGRvd24sIGFuZCBkZXZp
Y2UgcmVtb3ZhbC4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9n
dC5jIGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d0LmMNCj4gPiBpbmRleCAxZDJmYmI4YTBkZThk
Li45YzhjMzE1ZjYzYjI0IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9n
dC5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d0LmMNCj4gPiBAQCAtMTA1OCw3
ICsxMDU4LDcgQEAgaW50IHhlX2d0X3N1c3BlbmQoc3RydWN0IHhlX2d0ICpndCkNCj4gPiAgCXhl
X2d0X2RiZyhndCwgInN1c3BlbmRpbmdcbiIpOw0KPiA+ICAJeGVfZ3Rfc2FuaXRpemUoZ3QpOw0K
PiA+DQo+ID4gLQlDTEFTUyh4ZV9mb3JjZV93YWtlLCBmd19yZWYpKGd0X3RvX2Z3KGd0KSwgWEVf
Rk9SQ0VXQUtFX0FMTCk7DQo+ID4gKwlDTEFTUyh4ZV9mb3JjZV93YWtlX2ZsdXNoLCBmd19yZWYp
KGd0X3RvX2Z3KGd0KSwNCj4gWEVfRk9SQ0VXQUtFX0FMTCk7DQo+ID4gIAlpZiAoIXhlX2ZvcmNl
X3dha2VfcmVmX2hhc19kb21haW4oZndfcmVmLmRvbWFpbnMsDQo+IFhFX0ZPUkNFV0FLRV9BTEwp
KSB7DQo+ID4gIAkJeGVfZ3RfZXJyKGd0LCAic3VzcGVuZCBmYWlsZWQgKCVwZSlcbiIsIEVSUl9Q
VFIoLQ0KPiBFVElNRURPVVQpKTsNCj4gPiAgCQlyZXR1cm4gLUVUSU1FRE9VVDsNCj4gDQo+IFtT
ZXZlcml0eTogTWVkaXVtXQ0KPiBTaG91bGQgeGVfZ3RfZmxyX3ByZXBhcmUoKSBhbHNvIGNhbGwg
eGVfZm9yY2Vfd2FrZV9mbHVzaChndF90b19mdyhndCkpPw0KPiANCj4gV2hlbiB4ZV9wY2lfcmVz
ZXRfcHJlcGFyZSgpIGNhbGxzIHhlX2RldmljZV9zdXNwZW5kKHhlLCBmYWxzZSwgdHJ1ZSksIHRo
ZSBmbHINCj4gYnJhbmNoIGNhbGxzIHhlX2d0X2Zscl9wcmVwYXJlKCkgaW5zdGVhZCBvZiB4ZV9n
dF9zdXNwZW5kKCk6DQo+IA0KPiBkcml2ZXJzL2dwdS9kcm0veGUveGVfZGV2aWNlLmM6eGVfZGV2
aWNlX3N1c3BlbmQoKSB7DQo+IAkuLi4NCj4gCWlmIChmbHIpIHsNCj4gCQlmb3JfZWFjaF9ndChn
dCwgeGUsIGlkKQ0KPiAJCQl4ZV9ndF9mbHJfcHJlcGFyZShndCk7DQo+IAl9IGVsc2Ugew0KPiAJ
CS4uLg0KPiAJCWZvcl9lYWNoX2d0KGd0LCB4ZSwgaWQpIHsNCj4gCQkJZXJyID0geGVfZ3Rfc3Vz
cGVuZChndCk7DQo+IAkuLi4NCj4gfQ0KPiANCj4gSWYgYSBmb3JjZXdha2UgZG9tYWluIGlzIGlu
IGRlbGF5ZWQgaG9sZCB3aGVuIGEgUENJZSBGTFIgc3RhcnRzLA0KPiBkZWxheWVkX3JlbGVhc2Vf
d29yayBjYW4gZmlyZSB3aGlsZSBNTUlPIGlzIGRpc2FibGVkIGR1cmluZyB0aGUgcmVzZXQgYW5k
DQo+IHRyaWdnZXIgc2xlZXAgQUNLIHRpbWVvdXQgd2FybmluZ3MsIG9yIGZ3LT5kZWxheWVkX2Rv
bWFpbnMgY2FuIHN0YXkgc2V0DQo+IGFmdGVyIHRoZSBoYXJkd2FyZSBGTFIgcmVzZXRzIGRvbWFp
bnMgdG8gc2xlZXAsIGNhdXNpbmcNCj4geGVfZm9yY2Vfd2FrZV9nZXQoKSBkdXJpbmcgcG9zdC1G
TFIgeGVfZGV2aWNlX3Jlc3VtZSgpIHRvIHJldXNlIHRoZQ0KPiBkb21haW4gd2l0aG91dCB3YWtp
bmcgaXQuDQo+IA0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDEyMzA3NDQuNjgwNDQ4LQ0KPiAxLXpvbmd5YW8uYmFpQGlu
dGVsLmNvbT9wYXJ0PTINCg==
