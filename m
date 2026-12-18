Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558609;
	b=RWmt8hLbr/ntv/Sb49a/hlQSzs3RNQaONpjD4kFWU/JiW5iTyROCxol9VQxubuloPQRu
	 CK6lbBNPtXaf4eenCNY1F55LqMMWeB5Uwr5Eck3aQp0YCzDVWthdeIs+8d4rWdg44npFw
	 dZtc+n4zUmGIVR1cZOWmQ4G3iGtAQrtMWEbBwLxnU9kJCdtwUwKRrV/0Ci0Wtz8mL2TLe
	 XI6gi0rZDl8JDDTK7Ywfn9WzMLc8fnxSbCeZSZdaqurVogVIV4AJCAYmdFcoV1zscNGId
	 lxh3YKPRBuJExka4KUx3oHy3zmG6kiv2mfTJQU8a3RPDNBjI4rCfUnIxTK8lfkfx39g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558609;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nmYTW5dJoPNXJmz+X5I8WeGuqdZq0VHMbyPjF2+nflQ=;
	b=hCmQ3P0K/hSgMxzUerNCOswD7qIQIfSITTkF6yhCdOoKTwNWA7ryRXO/2xu7lkU9yyNK
	 Aggg8q8D/ZEEhM3eHTd0WV/+AdnJgMNFOElNfVe8+GA1F7iDZnJf1vvj+fxG0Ws6A+rBC
	 q7eM45THzEGeuit8dRbDg/hl2E5zipjU9A/RRKFfQFMfw7JFGELYANYNXn7RWV+Z+/woB
	 O9uQTVDuOFbxaAM19F/uRfxqGOorLlREbhLus+CR+FWb5GAdBzT7MeoHqy+OdaIH2Rq3s
	 9//Y8ASsJcSicHwm3202SPQGjYm8085uzoe1AhhT39oqlw7+Oxfh1DmHi1QFuRPN+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D4VC5mGp;
	arc=none smtp.remote-ip=91.218.175.39
Received: from mta0.migadu.com (out-39.mta0.migadu.com [91.218.175.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74773606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 01:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74773606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D4VC5mGp
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=RyyWljVriBGS1P3g/vGlNR/YCKFEs+xyRcatWm0Sm4M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797558606; v=1; x=1798163406;
 b=D4VC5mGpPv6Fl5JsNpwqFW2bHzUezqXLRnOEEyCLFom0IPUXO4yfhtSEaa4bCvqyjYtv04vF
 XZuUhlnf51tS7fg+RF7OLKAdSLvt2k6VdbTfyPCNCdkJJt/K404AMzUcoxaU4E8bJrYaZnz+Es+
 prW4e1KSEubEAkXxk2eGTYjk=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id d591f756f9b140ba;
	Fri, 18 Dec 2026 01:50:06 +0000
X-Mizu-Trace-ID: d591f756f9b140ba
X-Migadu-Flow: FLOW_OUT
Message-ID: <e1ea6956-d5eb-4c26-9ac2-ee20470d03c7@linux.dev>
Date: Fri, 18 Dec 2026 09:49:56 +0800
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
Subject: Re: [PATCH v10 14/14] cpuset: remove update_parent_effective_cpumask
To: sashiko-reviews@lists.linux.dev
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com,
 Waiman Long <longman@redhat.com>, Guopeng Zhang <guopeng.zhang@linux.dev>,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
 <20261212102341.44275-15-ridong.chen@linux.dev>
 <sashiko-outbox-265596@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <sashiko-outbox-265596@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/12/2026 9:37 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] cpuset: unused static inline helper is_local_partition() left
>    behind
> --
> 
> commit c2f143b66fa31feb6f8b076e7a25424e873859e8
> Author: Ridong Chen <chenridong@xiaomi.com>
> 
> cpuset: remove update_parent_effective_cpumask
> 
> This commit removes the now-unused update_parent_effective_cpumask()
> function along with the orphaned partition_cmd enum, PERR_NOTEXCL error
> code, and cpusets_are_exclusive() helper, and updates related comments.
> 
>> diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
>> index 26946216e1d1d..fdbbb2c72654f 100644
>> --- a/kernel/cgroup/cpuset.c
>> +++ b/kernel/cgroup/cpuset.c
> 
> [ ... ]
> 
>> @@ -696,21 +695,6 @@ static inline bool xcpus_empty(struct cpuset *cs)
>>   	       cpumask_empty(cs->exclusive_cpus);
>>   }
>>   
>> -/*
>> - * cpusets_are_exclusive() - check if two cpusets are exclusive
>> - *
>> - * Return true if exclusive, false if not
>> - */
>> -static inline bool cpusets_are_exclusive(struct cpuset *cs1, struct cpuset *cs2)
>> -{
>> -	struct cpumask *xcpus1 = user_xcpus(cs1);
>> -	struct cpumask *xcpus2 = user_xcpus(cs2);
>> -
>> -	if (cpumask_intersects(xcpus1, xcpus2))
>> -		return false;
>> -	return true;
>> -}
>> -
>>   /**
>>    * cpus_excl_conflict - Check if two cpusets have exclusive CPU conflicts
>>    * @trial:	the trial cpuset to be checked
> 
> [Severity: Low]
> Should is_local_partition() in kernel/cgroup/cpuset.c also be removed?
> Commit "cpuset: use local_partition_update() to update local partition"
> replaced its sole caller in cpuset_hotplug_update_tasks(), leaving it
> unused.  Because it is declared static inline, the compiler will not
> warn about it.
> 

Thanks for the review.

Right, its only caller is replaced in patch 13. I'll remove
is_local_partition() in this patch in the next version.

-- 
Best regards
Ridong

