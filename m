Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549284;
	b=HiR5POlUUiNApIqm+C+f8IyOzcgVTaA5BAxhGKh2m83yNkz2Yv3zQCyOc7l3CBMt7M7V
	 HtY+15WjC+ko0Dm7QxYkS0t1+I3+dlxqgImVNrJjacRWgtft6ccfnUfdXDDNRqbR3l0JW
	 qJOlhSUN52pUHzXQHJTbYRUVFzfPp1PGmrhu/VQ8yv09bRxH6imOS4tp8cnyUfjSmauOd
	 /QL2Yy83Cqemco/O5GXZU+6u7SRhYyfobeu1yB8XWeIS+By4N7fRStulYTng2wEcEQ3u+
	 UFtyVJShjyQ1hLKizypWg62IpIQVDVDyqwil4f0tSN5SbsT12JqThhRxFjJfD/iaFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=j3Sbs58u4UbtPzcCuIP65mPBFGHD435mj4a0qo5N+qk=;
	b=f9aUuQHDS/1g6fn/60T04Rh5OCxQwEA7KU+wDHgYPayrei+DZQWPJWNRNGpXzw5e9Ily
	 6wfzxVuclLG5PcTZvbbDp42Fhd23Bb8PR8WpSqTAJJsfUNaTFGkriv7zi9k8+xd9q8cOO
	 FLKgN3YtV+dnrMCLBqd60q8e69Av0woEZnib9CxXmaOO4mzDbMk5KV9UJst5ZP9fz85ef
	 Sxxg34M1Kh3iuXmhBrwCXR4cIjKGEaznt6D/IXnOSwYL+Rs4AiwJoHEj+RvWBBELqN+0B
	 L4lYLOh+xwkAO89leqw0w4ywMCRu+71Eg1LPmYcP2lSsG2IlV4QF3HcgOwll5jwsZ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bfKirPbc;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DB9606A335
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 13:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DB9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bfKirPbc
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso41291285e9.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 05:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798549282; x=1799154082; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j3Sbs58u4UbtPzcCuIP65mPBFGHD435mj4a0qo5N+qk=;
        b=bfKirPbchCgLkIPDad/i8/Or5icresJtxKxaAgBZ2u6imMLUXNUyg7frAFEfsGZIHP
         T/3dVwqRiyb5lSQsCZKiCRnbeGFekbjCJbOPivYjVJ5F9b00f7TjmrBsVrx1gqrnR70y
         RFXZT9c723qNK9/jKnrNfwMeCPUk+tAUzGpICbK+38HzLKnN1+jwntyZ5IWzjeRpP+vL
         MCICuWMa+2aR3o8vle0DK28IaExruBVSjnt/+6u+05hhvZx+ysjNV8S3OuF/dibwbecB
         YIgwWKMPH3/TgivEW/AkiukS1jOrfp4bU7cRTcmmmxTmyfiofPOzVPRdlrQA5PUB80yr
         ipCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549282; x=1799154082;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j3Sbs58u4UbtPzcCuIP65mPBFGHD435mj4a0qo5N+qk=;
        b=QUggPePdCj27c3oeMIAq/iEjsb89mIhCmoA0arMPe+l+VoT4LR7cupBnrC5QnerZCF
         adwgpaE3cR0JUZ3RA9IRSvcbh+cAxpTO2BXOojZzvOYLCB6QZXZXU+4FiLHcJVOOjuiX
         Jw5DH0VRAIM61O47x8ZPmSHA5XqWKSw04Npb4VE4qh4ybYpsBb3LI4sg8AoRj2alx/s5
         /mt52eACaudLMfWLfSEpzIwLkOtdaBMEm2OuKZ7S1LQjfeEdACUH3wXfVMBO5ziRDQ7b
         Bf4Z1SMhZ1cd7vDF3R6tKuzD4/7hzlqOPyo8pJlqH61M0Q3NRoCUiuba/di8Z7BvqwIn
         bXWA==
X-Gm-Message-State: AB4q+uGaZXrdpzREZFibQoIUujRcnhX0GZXjosknP/AE2FlPdENRrHe6
	RaPL7TTBI+a7ijTQ9nbdD3zwn9mboqTQ2jiAfmnD/QWqMD/Pil2sGl8ql4TF5Cryp058DkkmYdN
	9jaCJZtk=
X-Gm-Gg: AZFdTZf48KsXyx9LYP8RAStOV4Mg4+Q8Oiy1GuI6AdUqhufPiy53wptmJn89RosKA2H
	slQHc5yhVIsxio5bcDTrmSVtjG4JE2sHwzQn6CV0rFUMoCNVUCPf0/PhVDOtdbCijIIVqy3spp3
	Y6EhyKabkiMf+WTJaFbIdl6tOGJrrvPJNU3uOURV16x8i2osIYP9G8YteSUfTsXgIOlUkJx3mmq
	ez0Qzzynx3a0l0WOmnE4Os1LQvm7Z3lRdtKQwY7O+230kFnm3phifs5+sjGmhliRR6oUUBROykh
	HcBHgC27IObVALJAu1bEnjHcQ42eRwgaD4OBJAPPV1ToQkaiViXw/NzSsiDuXdN8gK+0TSDr56k
	OZUkrskTgqF59VsshFpTWm6N7ZL2zqq2+TxEs2cbm7POGz+kLYAZnD8ibfWLnI+9PwfRu5aQzg7
	wY8Mg92PX/yIcfGE0obff+udf671xn4pn9DweU0DBbq7U2jIPIKlfXanVpPOHMoPrRiBVBSMrxv
	pxNSrdJbxqL65ko8gXXtpwyTVhdkASi+aCTb0Gfbjl8qOumcMdHnigZ+mfILDuuL5mL0XbWS/jD
	p35wm3YCbwA40QMyNI8IQqol8uY4QTD89ICrFhPYH/Z4Ipx846Ir5ddoWPhalK5AZj9zb5P1Ukb
	WUkIe77AKDdc=
X-Received: by 2002:a05:600d:82c4:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bdcf8d7c60mr358907765e9.25.1798549281671;
        Tue, 29 Dec 2026 05:01:21 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm730389115e9.15.2026.12.29.05.01.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 05:01:21 -0800 (PST)
Message-ID: <ad2a705b-ffc1-4706-86fa-8e1f3b99411c@suse.com>
Date: Tue, 29 Dec 2026 14:01:20 +0100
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
Subject: Re: [PATCH] params: Fix a module_kobject leak when
 lookup_or_create_module_kobject() fails
To: sashiko-reviews@lists.linux.dev, linux-modules@vger.kernel.org
References: <20261229123803.622158-1-petr.pavlu@suse.com>
 <sashiko-outbox-291534@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <sashiko-outbox-291534@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 1:48 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] params: slab UAF in module_add_driver() via kfree() in
>   module_kobj_release()
> --
> 
> commit 376f1cda60f6ddee637f0bc342e86123366dbb38
> Author: Petr Pavlu <petr.pavlu@suse.com>
> 
> params: Fix a module_kobject leak when lookup_or_create_module_kobject() fails
> 
> This commit updates module_kobj_release() to free standalone module_kobject
> instances belonging to built-in modules when mk->kobj_completion is NULL.
> 
>> diff --git a/kernel/params.c b/kernel/params.c
>> index 8b25133fed242..49d8252782528 100644
>> --- a/kernel/params.c
>> +++ b/kernel/params.c
>> @@ -932,8 +932,15 @@ static void module_kobj_release(struct kobject *kobj)
>>  {
>>  	struct module_kobject *mk = to_module_kobject(kobj);
>>  
>> +	/*
>> +	 * Loadable modules embed the module_kobject in struct module, so signal
>> +	 * mod_kobject_put() that the module can now be freed. Built-in modules
>> +	 * allocate it separately, so free it directly.
>> +	 */
>>  	if (mk->kobj_completion)
>>  		complete(mk->kobj_completion);
>> +	else
>> +		kfree(mk);
>>  }
> 
> [Severity: Medium]
> Can freeing mk here cause a slab use-after-free in module_add_driver()?
> 
> lookup_or_create_module_kobject() does not serialize lookup and creation, and
> kobject_init_and_add() adds mk->kobj to module_kset before initialization
> finishes.  module_add_driver() stores mk in drv->p->mkobj and drops its
> kobject reference before using mk:
> 
> CPU0                                    CPU1
> lookup_or_create_module_kobject()
>   kobject_init_and_add(&mk->kobj, ...)
>     kobj_kset_join(&mk->kobj)  [kref=1]
>                                         module_add_driver()
>                                           lookup_or_create_module_kobject()
>                                             kset_find_obj()    [kref=2]
>   sysfs_create_file() fails
>   kobject_put(&mk->kobj)       [kref=1]
>                                           drv->p->mkobj = mk
>                                           kobject_put(&mk->kobj) [kref=0]
>                                             module_kobj_release()
>                                               kfree(mk)
>                                           sysfs_create_link(..., &mk->kobj)
>                                             <-- use-after-free
> 
> Once mk is freed, sysfs_create_link() -> sysfs_do_create_link_sd() reads
> target_kobj->sd from freed slab memory.  If the link succeeds before release
> runs, module_create_drivers_dir() can also write mk->drivers_dir and leave a
> dangling drv->p->mkobj for module_remove_driver().
> 
> Separately, if kernel_add_sysfs_param() hits this race and allocates mk->mp
> and mk->mp->grp.attrs before dropping the last reference, freeing mk here
> leaks those allocations.
> 
> Serializing lookup and creation in lookup_or_create_module_kobject(), or
> holding the kobject reference across module_add_driver() until
> module_remove_driver(), would prevent mk from being freed while still in use.

This was fixed separately in 375ab03e4cda ("params: serialize
lookup_or_create_module_kobject()").

https://git.kernel.org/torvalds/c/375ab03e4cda

-- Petr
