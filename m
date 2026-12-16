Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380232;
	b=DI1FnDtteziCcSYmhS0qyIH8oEuP2Zgb9HwFe+EAE6neztdDhEJ7gedvgb5ntCF0Miym
	 +LdudlGsoatjOFK79bF3IyHw71oJj58W/MC4A9GMZ6M5OxsiXsQszKmJwbOsQgvy3ld9s
	 8FsshmC+n+aP1PUuunoN5LbiloYw7KPfSgcpgCSlJ12UxPl//5PhBtrK6MzsxYOjONDhR
	 u7BUo6MH/RkVMtAhFQrg6SFJOi/lRO24M3cVuPAqXC7XyoeWBL/I+DUyios6XjeJkf6Ye
	 QcbZ/aXzoX1TLxzC9rQCQ3prj4RomHgzQOmB0EoGL8YR7b5uZ/+UXgG/V9VUH41vg0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380232;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ivesytxXgyoeP0QAHOlzSN0XAdOzpZyDl5MfAVJ4sXM=;
	b=ZCMgeAoiDNlT2i47XPgJvXzm50BJpbLT7G+zVtzmyTBsuggqBfD6hFBaagXuy9pAmaMP
	 drTGaSwrFZppiz4gyPOXcVdGFR6K1UrqN3tjOL1BY0vFbQU1J31kguDntJVdAxflZGL7L
	 bxsLJtBGYE9lWvX7mXWXF7tIdKNhI4PWF6hlt1lm/mvbA3MofW6eFZCw0vnXu8WhL4upl
	 WQmZeBVxMjbT2hg7Yj4eYHCs3h5rpyKmUkKJbCdEpd4afG/KZreowVo8dqhcWXMxfHGwh
	 muZ78fCSmx8UP/b1kzMGKLjNZTNOHbW29WZ40v6E1B14WC4XJTPtMKaI62XPxeo9hxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Jf93/gIL";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F243606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 00:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F243606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jf93/gIL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797380231; x=1828916231;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ivesytxXgyoeP0QAHOlzSN0XAdOzpZyDl5MfAVJ4sXM=;
  b=Jf93/gILFunjewTev6pHnO/lSMov0+lkS2jzGzL1BBM74oYkSVRv3tRt
   bRqfhhKN4P3/zWBXA+2g0xIubWCpGUT0c84ikNor9fvQB4+19Mt5JMwzu
   5OxfTnE1yJhWLUCkdlx8iodD7gxzgJ2GbvnYkKQkdnZp1FZSveXVJOEXT
   YTF5pistl51WAF6NWLvxTRGDKHTJtiaQKf7L7zBdxG/hxMtw0Qjg2sxsC
   YStqbNUJGHr0ELilExamL4grIRQGOpHtYyW1dPbc6n5oNcKkA0zfGHj86
   33ZAydP4UAIXomrLQQt/xjrB/Hy7PFFIwVhQWpSIsPUTHVyqldufoGKZb
   g==;
X-CSE-ConnectionGUID: RHUmxlQ5RNO48fGDuXLrjA==
X-CSE-MsgGUID: CSL6VisoQmyN9PoQeu/nAg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6401397"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6401397"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:17:11 -0800
X-CSE-ConnectionGUID: DdhUUQn3TbCJctV0zPJCKw==
X-CSE-MsgGUID: y7QsG255Rf2as0aXG7hg2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17415014"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:17:09 -0800
Message-ID: <c34d8196-4ece-48d0-b6b0-78345bd74604@linux.intel.com>
Date: Wed, 16 Dec 2026 08:17:07 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/11] perf vendor events intel: Update diamondrapids
 events to 1.03 and add metrics v1.0
To: sashiko-reviews@lists.linux.dev, Ian Rogers <irogers@google.com>,
 "Chen, Zide" <zide.chen@intel.com>
Cc: linux-perf-users@vger.kernel.org
References: <cover.1797367001.git.irogers@google.com>
 <8c98118864f162d6f24a0a99d88541ba0f7e5006.1797367001.git.irogers@google.com>
 <sashiko-outbox-271488@kernel.org>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <sashiko-outbox-271488@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/16/2026 5:43 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf: diamondrapids UNC_SNCU_MSG_RCV.VCR_WR UMask 0x100
>   exceeds 8-bit format
> --
>
> commit b4f1d4e2e50b5fac6f6903bf480cb2fc87bed3dc
> Author: Ian Rogers <irogers@google.com>
>
> perf vendor events intel: Update diamondrapids events to 1.03 and add metrics v1.0
>
> This commit updates the Intel Diamond Rapids PMU event tables to v1.03,
> adding uncore events and counter definitions across several PMUs as well
> as v1.0 platform metrics.
>
>> diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.json b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.json
>> index b5723a69725a9..31601565a120b 100644
>> --- a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.json
>> +++ b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.json
> [ ... ]
>
>> @@ -117,6 +932,125 @@
> [ ... ]
>
>> +    {
>> +        "BriefDescription": "Message received by SNCU: VCR writes",
>> +        "Counter": "0,1,2,3",
>> +        "EventCode": "0x02",
>> +        "EventName": "UNC_SNCU_MSG_RCV.VCR_WR",
>> +        "Experimental": "1",
>> +        "PerPkg": "1",
>> +        "PublicDescription": "UNC_SNCU_MSG_RCV.VCR_WR",
>> +        "UMask": "0x100",
>> +        "Unit": "SNCU"
>> +    },
> [Severity: Medium]
> Can perf parse or program UNC_SNCU_MSG_RCV.VCR_WR with a 9-bit UMask of
> 0x100?
>
> dmr_uncore_sncu in arch/x86/events/intel/uncore_snbep.c leaves
> .format_group unset and .event_mask_ext at 0, so uncore_sncu inherits
> generic_uncore_format_group where umask is config:8-15 (max 0xff).
>
> When perf parses this event, pmu_config_term() rejects umask=0x100 with
> -EINVAL (or silently truncates bit 8 to 0x00 when err is NULL).  Even if
> bit 8 were encoded in the upper config bits, uncore_pmu_event_init()
> would mask it out while event_mask_ext is 0.

Zide, I see your 64-bit patchset adds the extra event_mask_ext for IMC, but
I didn't see there is similar event_mask_ext for SNCU (maybe I missed it in
somewhere). Could you please double check?

Thanks.


>
