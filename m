Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365180;
	b=FwLgkMmGGwm+fkwOVIBMLouwHsNZzYVSBo4QKy+GYe4Fi+lJ1iN8NPuNcyOFSUypU1MV
	 xPE6w97NYQBfUWmN1M2l5v1I5U1tyzUvCeAjlOkWgSsBVL3jukPgDtMcXu2brtNpORI4T
	 FU0EFvbUMxu0rytMelek4EVmxMDgRfMIky9y7r94iBXvGV9edgUibPWfzh6kRPWSlURiH
	 1NpW9bQ4eIeuiVWb0WfZZ0GNJLnzC+ikJ7UbT0Waojdf/YvQvNjJFnFrdYmh475c8Yjzm
	 E9AKhYq7uoSV4XO7w6eeabrNkopPUibRPsDw7Ekl6EdhxPC0pwi5FAp44HkL36Mk47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LEPgdXzdwaGYnoUOIoTdQL/mAsv6rAf+16kIQMZNKOw=;
	b=PfDOASyZzW0aPfFPZ4sVdWyW/M7ZMLiZeLov4wBYDLCxNYFRZmDscC+cp61AwsY4uywO
	 3TgXxLAkGtyjtAy/gAsd576l8T7OYX5aFB+5zaiP1XFLtRmdlW/+BqnkE6fQGyxSzL9YJ
	 bzkGsbWHaXxN4cpMZ0jAsIXRks1vKxallUZhzpSACk3gxhb0G3M7j4pVSjlw5qx1qdg+L
	 QWQH98g5Bi0kyFOliyWco/bq75riKtLTQ67AhyuITvWbprKG5xTSkM+NZK1no/btSHqky
	 DL5IXjKLv4KIta+9zEgPNoLMnyAZhB+VfmhWihyMucsq0kQPOJZkneCIrWkKkNxlzmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jw47HYkr;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBEB606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 20:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EBEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jw47HYkr
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a357b1c649so900449f8f.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 12:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365179; x=1797969979; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LEPgdXzdwaGYnoUOIoTdQL/mAsv6rAf+16kIQMZNKOw=;
        b=jw47HYkrMf7YYBHk3gj77K6+WFtbo6jGaCdxdWa8Rx/uU9HUcz6z9FyYcyp0QoHAmh
         vS9qoI1rf4AsKKseFRtNOllvYvwXVBR1L/tvIK0hFvivPodojFqHnaBNxqgflyrTMxqE
         zQMTy4Ctihm38qwra1yi7SI1gzCJ9qIR+yqH1Gs32iTXRaISHBQdQ4Q1xEUaqNb+HPru
         FaQL2+WNYaIGg76bshbo2WvjjVkE/OtsE7zcrMz/GLSx48f6AbPjtGU1sGMfYIjY9BJg
         +LYh+CzlDU0/TEFG5Wf+UhCpSdP/Y9Dsq47J+23pU7dggm6Trul7mgJjzpJr30EhtNc6
         MEkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365179; x=1797969979;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LEPgdXzdwaGYnoUOIoTdQL/mAsv6rAf+16kIQMZNKOw=;
        b=H1ZSzu5eb5f7GUKrdDVXDd3e81TMs7WDN3opz2ZYIN+sBb5Dt+12s5Kb1x9bAacMsM
         JVo8XJQXjtPBN4xYh8orFAm5XlufhWcMnwqxwLXCW4RWtkNGTEMCuttlxK70jakFP4VD
         XcXeLMz6nE1N4jXvMDhPb1tLPu+ZRc0Twy7tHQUBjAhDGVFR+ONvOOQzj4e7I8Y5LSB1
         c8F5zEiNJx+9bFNkpDD1LWIErmkQEnHpN9dDK5+BcJaOi9JewdDVem/7ZUiS+ixpcK6w
         YXwXKSuajqh5lsjvSucOHGHpIffEiRP5v07AM29+OsrPXldkXk3FZ4/Z6g+3HzgxfzJ2
         xDdw==
X-Gm-Message-State: AB4q+uEMm2C/dfXGaUj/IZ8m1HWpY+qMQvvSGtFMVvfTBFC0LquBTV6e
	pyOTMYoYWs48ckdKBZMUChM7kc1NsSh9UlBTMQHGXwCcSVjBWC9M+O74zlhYVsEIERk=
X-Gm-Gg: AZFdTZdjIW4IqtaDUJI91kqC/ux47jJOeOmUhq6+ho5FKtgmafA56rgc/RG+ecD1j9a
	AJoEow+24zCpea1JN5Xm/7hv+DUYlfsiTNs0DyOIthRuhLTjYBA7wdjhjUYAmUGV4yVzZJmf+FY
	rtspIjLgTHUP1v2QdoAymwZoxGtlIv3bJCAzgKTCuL71Ji9rv0ZsLBGAg3sewIhSP8J2pVDQBB2
	788QoAo1Gp4OgRp4CgLkm/PSCSr+tRu4WEBheIq6iSEAAJqFAsg62xrzv8Xfns5VhblqmN8L8Hm
	p8UjTuXkOcCrzq29Pwry8Y9vdES1vh4pOroZzawyWQyNlk2iOFyMt9u3vPPGPJvhl5eilUR+sLs
	llgs0XPrCmw47qDR0Z1wlRWvFhh+HT5vdtGTKplDyd0nMuWokBbKHRQwOw1nwmea1cEyGeRwXJv
	NejoLQhXOZ5Ml3UBUzxc46ye7uSGcwfwc3yzkJVvFmJ24h8UhgplmYdKEPpFi2rUwDW/osKYPnM
	BWBM7Q8HsVqA1qbiuLUktmgLWFZF/pEjGfThOB7IQxhGYdzRz0gaTWfJFXygo4vy5btpwEQEikn
	Lu8wLjJSl/W07SaneDiSg0GnEY9o1wGKFB0zSHpn94a+EaZ0fnecaynvdIXTHmzc1UI=
X-Received: by 2002:a5d:6f0b:0:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4ea5d282ccbmr606470f8f.26.1797365178627;
        Tue, 15 Dec 2026 12:06:18 -0800 (PST)
Received: from [192.168.1.107] (122.37.152.10.bcube.co.uk. [152.37.122.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm716208f8f.0.2026.12.15.12.06.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:06:18 -0800 (PST)
Message-ID: <d266dcae-7827-418b-bc51-cf14ca0ccd91@gmail.com>
Date: Tue, 15 Dec 2026 20:06:17 +0000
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
Subject: Re: [PATCH bpf-next] libbpf: Fix double munmap() of vmlinux BTF on a
 parse error
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261215-btf_mmap_munmap-v1-1-a0cfc7d929a6@meta.com>
 <sashiko-outbox-271409@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-271409@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/15/26 7:57 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] libbpf: btf_new() clearing raw_data breaks pre-7.1 stable
>   backports
> --
> 
> commit bf9f13ab8b272ae5f72576d15b20eeedbb41b898
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> libbpf: Fix double munmap() of vmlinux BTF on a parse error
> 
> This commit clears btf->raw_data and btf->raw_data_is_mmap on error in
> btf_new() so btf__free() skips munmap() and leaves unmapping to the
> caller.
> 
>> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
>> index 189d0496db3b1..bd0c69eb0a500 100644
>> --- a/tools/lib/bpf/btf.c
>> +++ b/tools/lib/bpf/btf.c
>> @@ -1409,6 +1409,11 @@ static struct btf *btf_new(const void *data, __u32 size, struct btf *base_btf, b
>>  
>>  done:
>>  	if (err) {
>> +		/* the caller unmaps mmap()-ed data on error */
>> +		if (is_mmap) {
>> +			btf->raw_data = NULL;
>> +			btf->raw_data_is_mmap = false;
>> +		}
>>  		btf__free(btf);
>>  		return ERR_PTR(err);
>>  	}
> 
> [Severity: Medium]
> Will clearing btf->raw_data here break stable backports?
> 
> With Fixes: 3c0421c93ce4 ("libbpf: Use mmap to parse vmlinux BTF from
> sysfs"), this patch will be backported to kernels prior to commit
> 087f3964f4b3 ("libbpf: Support layout section handling in BTF"), such as
> v6.18.y, where it applies and compiles cleanly.

I'll remove fixes tag in v2.

> 
> On those trees, btf_is_modifiable() checks (void *)btf->hdr !=
> btf->raw_data.  Setting btf->raw_data to NULL while btf->hdr still
> points to the mmap()-ed buffer makes btf__free() call free(btf->hdr)
> and free(btf->types_data) on mmap()-ed memory on any parse error.
> 
> Having btf_new() take ownership of the mapping unconditionally (calling
> munmap() if calloc() fails) and dropping the munmap() on error in
> btf_parse_raw_mmap() would work safely on both mainline and older stable
> trees.
> 

