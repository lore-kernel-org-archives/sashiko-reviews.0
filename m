Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572107;
	b=0oTezbrxQMWs/gmcc3aqgu+p8LrlblXP5zilbqZxXKuGpfksOkYT3WFQJMQ/W5zrImse
	 563l5rGgqaB+bKJqOF3aGCxmWi2fFu2QdWFBYV10+7y+HNS0Y92ioI2B1BVk/TKsZczIv
	 9XWStG0XYAArkzYQvXNJbtO3Hqiq1Uo+Gm4dywUaESKMvzz2HY9L6cdEbo22DXHowtaj7
	 5MNRDIMHEkfPppp/l9iyJQyDmn6hsIM7J7Xo7fa3SVpYFu55mbqiOUZlGRxFPV5UMMe4Z
	 hhRNBUzSwmPJGV+ZO0LnGfVtfVWlOaG5dT3lAI4TwKWJc+dCG03c2ghZ+gHUhgoMqcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572107;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=HbtzgrQMBAv/AVuG2yMRrGxz+DQZqp74/ylzLoJn8lU=;
	b=4gTNnIw1y44bWCEKA+aw8mObD/LvKuG1oDfFXyU1LpLTHJR5xGVi1x1cVF0pAbLgfHBl
	 oYi8h6ZmotcwbPmoWvsPyUrtqFRUMBWX9VrWleK84XtETOFJKbD3193VFKppSEytgfy+l
	 hLkdt2yILuApg2vvtJSGz3GP+UXTZ0+zFS6XRZ5jYKOSr+/h4lDKo/QgNaEV/ib1shQj3
	 1lE8Ak8LIIdY3MIsiNTHg2bNk3x/VLM2TZPwhJWXz4UEG3R7b/XEKstDTt79rnVzb9jT/
	 ppLykwIgiOCnfuRlDniHOvCNtFqwvv2kqlDWNsPgjdA4nOxYZ7MIwFwRza63SunXxnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=edY1XNiB;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA2E606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 05:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=edY1XNiB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797572105;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HbtzgrQMBAv/AVuG2yMRrGxz+DQZqp74/ylzLoJn8lU=;
	b=edY1XNiBROGDzyioXcCCgwSlKVCpOBisPVVdSIoMVEoIhA03Dh9061BIwdCwpFOHerfjKR
	27ZD9FQjZcj7ffzlHygTQcY11rzfLltkzw5dTUjv+Gtn1WKqm9WdgSbfVKuzO1MsJNNzlF
	3CMZR/7277zYZKara1qVuOiYfWzBuhM=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-621-xxdN1MwSOGqedZubcPLXEg-1; Fri, 18 Dec 2026 05:35:03 +0000
X-MC-Unique: xxdN1MwSOGqedZubcPLXEg-1
X-Mimecast-MFC-AGG-ID: xxdN1MwSOGqedZubcPLXEg_1797572102
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c31c624c20so49669e87.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 21:35:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572102; x=1798176902;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HbtzgrQMBAv/AVuG2yMRrGxz+DQZqp74/ylzLoJn8lU=;
        b=2z4X7wgbatj6JXmCtVA5nOMYTMRux8jXJXQCB2RRTQRcVM2REA52NC7W9lsouHKw79
         UhemRAITfQaCUW9xftQZMoeAnlziuCsO9Pw5GncKlESbgZjnsnSNf+UB2auYmpG8W5LH
         LZfSY/A2KvHCNjcDdrm8ZmecUzTGQf6NTGL+JbkZqA6wkbkjyJvjSg2W8WXZQoSJFkUD
         a/IFzV7qLlbbCwnJrAsHpVoS525JQ4wKSbeItehlVxYCYMY/r7LEl7WY6V0nRwJLzaV+
         N2doi7BRgqU88aIDnY8DTLyaRwgnJL2IbKO6mEBAakVXFsVEnc1JjnAr6fk7LHazCCxm
         VI8w==
X-Gm-Message-State: AB4q+uFNvsaaDXkn0Qe5/LJ5kLAf2e+CtohfHTUGauXxQhl5mPiunR9p
	7wVYQmZKp3uQsIlwBnmjyA6X4eTudUFINesg9dsN2zfdzoR39k/7jHNqFMHMHEsQnJ0UKLlDupG
	dzXiSPCkkTQNkEs0XPuGRtWybYVddMG69/3ZQ9zvOpsL0YRwCGSGkdO4CufM7k+hzexKOs7T3p1
	W/Nf8MW1hrrx3rgNKiGqZXaO1jZx6QHb/XaYiJedEc10uhJmDC2l/zsCQ=
X-Gm-Gg: AZFdTZcrB/7UPfoKNqIALxbBDudINhxWO9QGKNQDjjNzxZi75UZzi1rE/djeZBu/SWU
	AoiocYGf0RIK6ZdcP5asfQfshEVvYtyrTW+OKY0es7vs/jOv1kREvPhkV43q18iR5CBM8G7twHb
	19Gso2gD6kl44JCzxVae0ODWZrbFRXC2YM2nEEkPUVGjsrEWZYimjqSPFiqjCPKWIdAyFzAKU/D
	VC2bb8M0fPWmhikYr49La6QGTtHzKC82DM4Ub67cGJXH6MrmyjhFWifZ/r3bN6tI2acHNdsFCkq
	ZFVH3nwcUgvkuMy6wskD2OekDkkIoLJFLEZ13N20cqmAIa2OzfgwNk8mdq8IEuiK3WwTEkgNRoc
	VSCHEqPLKEDg3exv9IJg5puI1YOwpx4+1HtvsBEMoKF8zvUpPrF9llK8wDL4rn43hmfWpXVVhLp
	thIVfWS7xndnHtDoA=
X-Received: by 2002:a05:6512:400a:b0:5c3:384d:e2c4 with SMTP id 2adb3069b0e04-5c55ad8e6d6mr1203699e87.61.1797572102092;
        Thu, 17 Dec 2026 21:35:02 -0800 (PST)
X-Received: by 2002:a05:6512:400a:b0:5c3:384d:e2c4 with SMTP id 2adb3069b0e04-5c55ad8e6d6mr1203668e87.61.1797572101523;
        Thu, 17 Dec 2026 21:35:01 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540400246sm2202059e87.37.2026.12.17.21.35.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:35:00 -0800 (PST)
Message-ID: <92d6b7fb-2777-475d-a576-8619212d6cc8@redhat.com>
Date: Fri, 18 Dec 2026 07:34:59 +0200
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
Subject: Re: [PATCH v19 11/19] lib/test_hmm: skip only a dmirror's own MIGRATE
 invalidations
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-12-mpenttil@redhat.com>
 <sashiko-outbox-276723@kernel.org>
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <sashiko-outbox-276723@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jFHbZmjrRvq8WOsTEpLx0vXfiai0tk0kkCrnHywpH6Y_1797572102
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 06:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] lib/test_hmm: uninterruptible ioctl_mutex held across copies
>   and uffd
> --
> 
> commit 91351e489d4b90819a907122f344974d2d2dfbfe
> Author: Mika Penttilä <mpenttil@redhat.com>
> 
> lib/test_hmm: skip only a dmirror's own MIGRATE invalidations
> 
> This commit records the task running a migration in struct dmirror so
> that only that dmirror's own MMU_NOTIFY_MIGRATE invalidations are
> skipped, serializes ioctls per dmirror with a new ioctl_mutex, and maps
> the backing page for device private pages in dmirror_do_fault().
> 
>> diff --git a/lib/test_hmm.c b/lib/test_hmm.c
>> index 545e4d39e6214..914dc212f53e2 100644
>> --- a/lib/test_hmm.c
>> +++ b/lib/test_hmm.c
> 
> [ ... ]
> 
>> @@ -1634,6 +1659,7 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
>>  	cmd.cpages = 0;
>>  	cmd.faults = 0;
>>  
>> +	mutex_lock(&dmirror->ioctl_mutex);
>>  	switch (command) {
>>  	case HMM_DMIRROR_READ:
>>  		ret = dmirror_read(dmirror, &cmd);
>> @@ -1676,8 +1702,9 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
>>  		ret = dmirror_read_unlocked(dmirror, &cmd, 0);
>>  		break;
>>  	default:
>> -		return -EINVAL;
>> +		ret = -EINVAL;
>>  	}
>> +	mutex_unlock(&dmirror->ioctl_mutex);
>>  	if (ret)
>>  		return ret;
> 
> [Severity: Medium]
> Can holding an uninterruptible dmirror->ioctl_mutex across the entire
> ioctl switch cause unkillable hangs or a deadlock?
> 
> dmirror_read_unlocked() passes a zero timeout to
> hmm_range_fault_unlocked_timeout(), which can wait indefinitely on a
> userfaultfd handler, and copy_from_user()/copy_to_user() in other ioctls
> can similarly stall on userfaultfd-backed memory.
> 
> While that thread holds dmirror->ioctl_mutex, any other thread calling an
> ioctl on the same fd blocks in uninterruptible sleep, cannot be killed,
> and can trigger hung-task warnings.  If the userfaultfd handler itself
> issues an ioctl on that fd, it deadlocks permanently.
> 
> Since only dmirror_migrate_to_device() sets dmirror->migrating, an
> exclusive mutex around the whole switch also unnecessarily serializes
> concurrent non-migrating ioctls on the same fd.  Using a killable
> rw_semaphore (write-locked only for migrations) or keeping the lock out
> of user copies and unbounded waits would avoid both issues.
> 


The mutex makes the skip safe: the invalidation of the one migrating
task is skipped without a sequence bump, so a concurrent migration
would overwrite the record, and a concurrent READ/WRITE could map a
page that is being migrated away and freed.

Waiters would still good to be killable, yes.
The migration ioctls fault with mmap_lock held and without
FAULT_FLAG_ALLOW_RETRY, so they never block on a userfaultfd handler.

A plain mutex keeps it simple; this test module doesn't need concurrent
ioctls on one fd.

Folded into patch 11:

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index c25fc6ded0c0..88fb231e41d4 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -1866,7 +1866,8 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
        cmd.cpages = 0;
        cmd.faults = 0;

-       mutex_lock(&dmirror->ioctl_mutex);
+       if (mutex_lock_killable(&dmirror->ioctl_mutex))
+               return -EINTR;
        switch (command) {
        case HMM_DMIRROR_READ:
                ret = dmirror_read(dmirror, &cmd);


