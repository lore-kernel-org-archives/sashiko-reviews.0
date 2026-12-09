Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796845191;
	b=47Hw+uUeYECc6HBrNbzb17d0N7WYeNeMDZ8C/cKuwiyzL1KqDSyUM+eXCOF3D6ffhqgW
	 D+LX9KruiNYhqvZh2/wykPg2680dZ+bvqxLUOdjlaom25KHzaXEPk1jj469Zt1JvG9/6a
	 3QWBPh/y2xmgSkRy5jqB309uWsHDqWL1B12CWWES9zTlifuIVcdo/bOYdjbaSAmoSehtY
	 CdWfZn867h7uxf7t2s7b3Cgjho8OsHx6hDLNysJ56RkxxffqdzafPS9rr+fwpEpGRj2En
	 uE+lF4JP9A6oNxxaI7541ELEltaKMtwMlWzIy0zjZR7z6s2cXesdIgOrnx32F1PDm+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845191;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Organization:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=t/p+5ggxt2pIi/I5WUEkiyU/W9QIOTXU5SbPQpBZBmc=;
	b=1Dh5usblVIqLt0NYWgyu1X5o8AA2X6ix6eZYNgH0eXp0B/RixfY6uNw3+PW/a4soIOAZ
	 Qm8GR26aBO3bxaodPKxn+6K/gKLeOFrt+7kCIZtIYsgbgROkImFTp8DDMX89cTseDE+iP
	 riBXU0xISAscLDfzUGDKpOCXMIWlueV4+dslhY0aV/JgP8Z9HxyEwF32uryDlJArRQ81o
	 8DUsXd/qYmwZmkaTr8iKJdm0a+q6U8RKs7Xtx7I8s603UmD2D5zKR+0fWeH/3wsQxu1S0
	 qQg+rcFD2nlxfU0gdfPH/avSGbviFLTEUZzTLrIAojFPP9HUvtGGfP43460J0SYn9zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EIn9VBFS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E4A606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 19:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14E4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EIn9VBFS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796845191; x=1828381191;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=t/p+5ggxt2pIi/I5WUEkiyU/W9QIOTXU5SbPQpBZBmc=;
  b=EIn9VBFSzOEzJLAciM/AT4GC1sSF+V52El6hvO1AX5Dlp2NBCANSeNxk
   fiyNfK/UexBRZFH8AMWy8mrz1uTpNyMNV+PzItu8uITADWg03m7ohwZUb
   0V+UrTl1ygSIBLt2sFXr6cI/IOeFzpexms5SzNlOyZS3IEsXRkwShr35T
   OST9lx1lnFMbwuzFtMc6gNQsFQnxRv+Oevsz8G9l8R/q9n+zmGyEnNlXE
   0QKHc6LG7YHIj3YDzHPEFGaRzvUWK6ztAqLYkyB9Wa6AzRjvlXqcn7P5m
   cisNoo2nNtJouR26ysWtIP7d/vOxJKRlU0wrs3fLAWfCJbkBq2uakMHld
   w==;
X-CSE-ConnectionGUID: ZGT4EqOWS9eQd+L8byU2lQ==
X-CSE-MsgGUID: 4O9QuhMtTvOmGzoD2bl6YA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5738537"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5738537"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 11:39:50 -0800
X-CSE-ConnectionGUID: NpoCHsgxRRySrna4Jyb2Mw==
X-CSE-MsgGUID: 5GepdNIEROuwr7WPn5L0hQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15396624"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 11:39:50 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:39:49 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 11:39:49 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.6) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:39:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lnSyxKs0ptHDkRswHy5flUn2sSj01c2LeECMgN99mZD0YTrkaGBZZ927orEHKEsaFE0nXANiCv+8+EcCgmD7Oj9qf5wVkaw2W6OzmHB/NFVaWe2O1NpmBauJm9dnY04RQPdBAaBCneN3+v6qFq7YoyMQtC0xE3WzJiSzsZwDSA0QnJLaLi6Qt4FGJ9CVYQSlzfbHa8BoMuJZh0jcJazQj9/IVJDdOjYcO8eJUHGJ1MpFzdiZuAwNjBljTPWpIaFjzDUWxWS8e4Uf0DOPTqS196NwOCh0bvGXDA7qTmjVbxx3R6PGPkuGw2XoDvbzKvqnrltwtbaCQw5gP6vfpfuJ2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t/p+5ggxt2pIi/I5WUEkiyU/W9QIOTXU5SbPQpBZBmc=;
 b=PX4dRLVotYu85//hzntHXWB0ShQfPVqwIgYU0ZVQ5R0S6OVUD+KnT+ng/2jBLfDwyBmsUxaTAVxX/ediifGNejMSkkPZbVTqQU2+r1/59DDraTDps0wWH/NZprkWbPjv6oCM6UvGqJEbCEUrnddDif62M8UsBMfMEJ49KgMBdKqyv4517Lam6VlA6ctqBnllMSZrvozQghgGwj2mNB1+XU96mBOA85qlgpahfzK4jILBgz2dQyhDZXA8sdYwWcB4WiBX54o2ggECp6d8FM3GF+WwQk2LckPLb+ruW3iINHx1owDWzD4UppfXr0W6BSzyx3qBon1CmItXhwl9gTRQjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH0PR11MB7633.namprd11.prod.outlook.com (2603:10b6:510:26c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:39:39 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 19:39:39 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <sashiko-reviews@lists.linux.dev>
Subject: [PATCH v3 10/13] drm/i915/ddi_mgr: Keep AUX access consistent with DDI pool routes
Date: Wed,  9 Dec 2026 21:39:29 +0200
Message-ID: <20261209193931.32697-2-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-11-imre.deak@intel.com>
References: <20261207192418.1584765-11-imre.deak@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GVX0EPF0005F6BC.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::646) To IA3PR11MB9273.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH0PR11MB7633:EE_
X-MS-Office365-Filtering-Correlation-Id: e24ffe62-50bb-4bf0-17e1-08df562c299d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|261028144727099003|261009223027099003|10067099003|261102123227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: F82t3dzR36UIQuAkHDaoApJFgvugvb88FO/qB5PTrZO/Ke3cvwfMkQUrDtNRgQbLB6lLfMkRHfep7culjCK8LZVY1l2V4CcowWYyM1FjuWhMtL1C195Q6N8/Xv+ufiTLowXWJfUq6PryWkNHn0WkmkpYvpUIM22eKk7sauKtT9SfBu4s6+gmV8oQ3Hlec47CpGPgE2uqjtDDErgwAHkiK8XaUTMQvyJoJPqYtDbNOsJsI27dnVITSIx1XT+IaUCC7iW0E67iog3snNBf3+DF1D+WV0YnQ9pydfZGDZx3aZiyxvHCs1aRfLnYI6l5uLMJX+RCywmMXwCcaSRlhD4R7W5vHqBujtsafkDA7FjlCKXh1/re2vo20LfmDKbD0ARbeeQwrIOG9u5TIgzmWA4/k56zfh3wdW3jGwZnE3s039qjLmbvtt47PjoApLbrG/Et4Cwtsokfx4Bwy+gYHTjCSnKQEqc8aK87w+ApOqaUDPV0BGmvVVicS4mmnZ3T6fWZiHeSwOEFNYZ5kmTlD/IxZiT3+7I8ckM1T/kzgGxIE3wECEYCtGISGSaQkt54nCtqIuQW0ah/Yu0XnX6FzOXAmRvYyYi/aVaZsV/GnF5CZKaEzcoLXO2PUKpL7obUivNjGG1GT0m/RkZAArZIAri6i8eUPMVJSQtfRrLQoH/EXV4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261028144727099003)(261009223027099003)(10067099003)(261102123227099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wnPZ0XzqwI6wIWvEm45Gq5h+7KWk3nmmTMXpd/U2z2we/lQWHxzBRihFcmZ+?=
 =?us-ascii?Q?DX7XiRMDkXwQiDiH7blNVafd4QOI9UZp82f12Ewp8MhYrwfJIHfrS03d7DJR?=
 =?us-ascii?Q?MbsyFQbmW6bk2y9W4/GExa1FiTiIOPQneUeLnU0BaORW9Nf1g2b7fed77zpK?=
 =?us-ascii?Q?vIonH1aKlHyb72Ji3i/q0kOaFI+mBYGP0FFSWnQ7XoziFm74MS4cp9mJrA+3?=
 =?us-ascii?Q?Hybv44kYDtcoKjSd1cIBmnb6x2n1EujS/GukPZIb/kf2ghC4kGQUejLWwcHv?=
 =?us-ascii?Q?RnqbwQa/biY9psPAgfZ5VJngtOXmrdXSF9XkweIKOsqgjJRK9dDzWX9Kd3nd?=
 =?us-ascii?Q?F7Jtw1us/UUiIIr1DP10Go4MyGFgr1FrV38FxSF5bTg9oahM/V36l24yT9HQ?=
 =?us-ascii?Q?m0IBLb3asVoneh3DxSgQ60RgmuhKS/fjy8TscclIYRuSuiXA6v9OoEQgrD96?=
 =?us-ascii?Q?W5P2IdCyKP7v3O1I0KgPx3gjJyu8N9FR0H2VBSF158/mh7qrdheq/jwpBKr4?=
 =?us-ascii?Q?R1zht+5Lx7D9fhI+kuDxFyebiZsfqL4bkFr7s0ng4SgX6KDsBN7bROhX/3tE?=
 =?us-ascii?Q?nY/80q6h+ezbT6d4JWdotGBgUj/Y6lT3vRohLhhpTD5g58OWnvEdtCPdGxUk?=
 =?us-ascii?Q?bh5q81i157uQuR3fA12ShFGJwVgTumIo0IvCh+KJTaqEyE+/TbXEXITnLaB6?=
 =?us-ascii?Q?YXiuxvmb/a3NVZZTpI2GsywhmXHcd+z+a4eWDQMEmsO4UiSOGEhxCs3uSFJ8?=
 =?us-ascii?Q?PETL98ey+m/Vh1sBBvrte7hBXRAJteObCAmwpkg7GcLXmXj5NgLcwJMNLnIU?=
 =?us-ascii?Q?0YolL4+D/mGasJPN2r+wyi8CN8kN7QvvO4K5RJRvggphwuKHE+9Qxq0g7Ilb?=
 =?us-ascii?Q?9kvUtcq6PtNKyVlLdtmVpLrWQVj/48Z4VGw1/tnXvrs50EDAgZlK/o0HSc/D?=
 =?us-ascii?Q?nP2IWBP+IFku7e5rYyth3JdU8mYZ+tCLhbGfAPREhxOvjycKrvIWnceafVZn?=
 =?us-ascii?Q?fUVFfOeiKKrOX8K+kitj9nSNNlFMV4PkfpKy3U1AqgFYl5OqVdKhF5OvWXgt?=
 =?us-ascii?Q?o9cBUHox/LVX0LwrRcSFayHTRJu+6Hy0m1fHEAC3OPGYDeDYPx3xhEOZXkIj?=
 =?us-ascii?Q?+02gUj9dU5Bb6A5j0gv9CESSlU0jHWO4dlWxM7vpwZssSzK9H9aVFz21h1R/?=
 =?us-ascii?Q?4620x+71wxfqd3w01DG5xP1FoG+BStoImj7KvFc7qH8MRJza4Ttor6Mu+/8z?=
 =?us-ascii?Q?AYmKkcCcl2rFQuve3vACDPP96BaOrCzjzbYCFC5wFGunYRKA130MszURycQ+?=
 =?us-ascii?Q?OtJEN7z4jgwrEfljWmVi++/p3Vb3TRiyK70ObSY5LhGSwdgZiKeHfmxlyijX?=
 =?us-ascii?Q?tdIinT7p9blAfBW7oxvf9J3cqNmEVp6VNzZ8opVe4u9jgok0TosXG9h2ER+Y?=
 =?us-ascii?Q?AaIbFtBotCD4PlNHvQvydp/zgzY20BAyRyRR/HfnjfZZX6JVhvz2ruOfnZ86?=
 =?us-ascii?Q?a/npQO0vLSkjr9Ly7X5ooQpwW1xIdiLahhY6fst84tjufEzgZrSAQJT4qike?=
 =?us-ascii?Q?XnxNCAvdnSw865Q9HiqdRCtOWF6CE1rjf5nJ3E8FsZ5rm/jRLVnVIn+yP4Mm?=
 =?us-ascii?Q?4klh13Xi7gItpiYox6/weyCdVilSTVR5RY8NoCtqe046VOEe3b8lOA9txJSZ?=
 =?us-ascii?Q?aygV/pQZPD3rzygxTz1XbuKUcfn1LA8XQVImW5tylg1MUDNdf9uN7wz7x24k?=
 =?us-ascii?Q?UF6r83TnRg=3D=3D?=
X-Exchange-RoutingPolicyChecked: n+I9GXlYDKXz+Vk8QVPk0ns0/snTvmIiZJAKG43Vq2c63Q8nX33eDuu2fRBi779wsljkWWmWUNXI6Plf5iDs3Kh0eszjsYK4BbMlyRbGTBIVcM7RuGRKGNsAHrmwhah4WNTB2QqEtm5m5XqSduebToIzc4aKVZBxW0OQHSQcKpeo73OA5QDcNI+FjdwqaO+bZ5hqfrp1Q9jaXnY+uheLXy65jzvh8EW9/DYIWywCqesb2sc+5AZHCDM0xe0mVK5UCl3bw+bnbLW9ZrG7iPluwz/PAdtfDFxzvHj7CZA2WL9uiu2UaiO9ps/6SwMg+OVKnAqowBEzonrxe4bZuHZcPg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e24ffe62-50bb-4bf0-17e1-08df562c299d
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:39:38.9984
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F0Cx+Ou6BPq012S/gKbtYbQ/nS6Qlp6DSPzzhoFVRrNmWQQUBeGSyKb8qQHGjEg8wt6maIN0YEpz1Z6UuLXkcA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7633
X-OriginatorOrg: intel.com

Select the AUX channel from the VBT entry for the encoder's fixed DDI.
The other VBT parameters follow the physical port through
encoder->devdata. Preserve the DDI's VBT AUX assignment and the existing
platform-default fallback when no channel is specified.

Reject AUX transfers when an encoder's DDI serves a legacy PHY whose
VBT entry has no DP support, such as an HDMI-only port. The DP connector
registered for possible alt-mode use must not issue AUX transfers to
that legacy port.

v2:
- Drop the redundant pool membership check in the AUX availability
  helper.
v3:
- Check AUX availability after locking the Type-C port so runtime
  resume can restore a freed legacy DDI first (Sashiko).

Cc: sashiko-reviews@lists.linux.dev
Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_ddi_mgr.c |  6 ++++++
 drivers/gpu/drm/i915/display/intel_ddi_mgr.h |  1 +
 drivers/gpu/drm/i915/display/intel_dp_aux.c  | 18 +++++++++++++++++-
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
index 7294d84994f1e..3da77776579f8 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
@@ -226,6 +226,12 @@ intel_ddi_mgr_get_devdata_for_ddi(struct intel_display *display, enum port ddi)
 	return intel_bios_encoder_data_lookup(display, ddi);
 }
 
+bool intel_ddi_mgr_aux_available(struct intel_encoder *encoder)
+{
+	return !intel_ddi_mgr_is_legacy_pool_encoder(encoder) ||
+		intel_bios_encoder_supports_dp(encoder->devdata);
+}
+
 static struct intel_digital_port *connector_dig_port(struct intel_connector *connector)
 {
 	if (connector->mst.dp)
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
index 887075e019770..db10d0e8b3a97 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
@@ -19,6 +19,7 @@ bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi);
 bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display);
 bool intel_ddi_mgr_is_legacy_pool_encoder(struct intel_encoder *encoder);
 bool intel_ddi_mgr_encoder_has_lane_reversal(struct intel_encoder *encoder);
+bool intel_ddi_mgr_aux_available(struct intel_encoder *encoder);
 bool intel_ddi_mgr_connector_available(struct intel_connector *connector);
 u8 intel_ddi_mgr_ddc_pin_for_ddi(struct intel_display *display, enum port ddi);
 const struct intel_bios_encoder_data *
diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux.c b/drivers/gpu/drm/i915/display/intel_dp_aux.c
index 71bcb26240ffa..93059c3232084 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux.c
@@ -5,6 +5,7 @@
 
 #include <drm/drm_print.h>
 
+#include "intel_ddi_mgr.h"
 #include "intel_de.h"
 #include "intel_display_jiffies.h"
 #include "intel_display_types.h"
@@ -309,6 +310,12 @@ intel_dp_aux_xfer(struct intel_dp *intel_dp,
 	vdd = intel_pps_vdd_on_unlocked(intel_dp);
 
 	intel_digital_port_lock(encoder);
+
+	if (!intel_ddi_mgr_aux_available(encoder)) {
+		ret = -ENXIO;
+		goto out_unlock;
+	}
+
 	/*
 	 * Abort transfers on a disconnected port as required by
 	 * DP 1.4a link CTS 4.2.1.5, also avoiding the long AUX
@@ -933,12 +940,21 @@ get_encoder_by_aux_ch(struct intel_encoder *encoder,
 enum aux_ch intel_dp_aux_ch(struct intel_encoder *encoder)
 {
 	struct intel_display *display = to_intel_display(encoder);
+	const struct intel_bios_encoder_data *devdata = encoder->devdata;
 	struct intel_encoder *other;
 	const char *source;
 	enum aux_ch aux_ch;
 	char buf[AUX_CH_NAME_BUFSIZE];
 
-	aux_ch = intel_bios_dp_aux_ch(encoder->devdata);
+	/*
+	 * VBT parameters come from the PHY-specific encoder->devdata, except
+	 * for the AUX channel, which is tied to the fixed DDI. Use the VBT
+	 * entry for encoder->port to select the AUX channel.
+	 */
+	if (intel_ddi_mgr_is_pool_ddi(display, encoder->port))
+		devdata = intel_bios_encoder_data_lookup(display, encoder->port);
+
+	aux_ch = intel_bios_dp_aux_ch(devdata);
 	source = "VBT";
 
 	if (aux_ch == AUX_CH_NONE) {
-- 
2.49.1

