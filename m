Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501066;
	b=yGU+RNx8k8Zp0PUWtefP84jpbOjE9XpmbKfpqASmMXKfERIk+PzmEaAlpY4rI7YeTIIz
	 DqoiPU9o+zJucQL0brN8XB3BG+///4UwZXwa792DnGjEVTkGLj0PpBDKBtYQzUlCqpKqD
	 Nftj/tEFfpF1Tb1oYvbecfu3wrfeOZYyo9RG96KCZev5pGd9npfcv15COzmH+P2eanJdG
	 BH22o79bisFCM6YXROv1mPu3cRr1y+SnhFVXt2pIm4ET3Fg1+9LJei1JNQYGMHqadlY04
	 860WLAsEZAAp57L8uiM99MuqfswrQO0LvZA2rxQjc4z8H96jwxglrinP7IH2ItvMrCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XtfTA9RfczTr0vf1VOjTnzmlsoDfbaaAoeYxnhgP6zo=;
	b=qEGpn14F4Iqg839ueloCXAQQ0BH9wM/I3yzHP9jDrn6Dh5CKyr4CuwtZPkOPwkgUaIcG
	 hV9Di4Z6Rcg4yapdya+rFkLnEOSzIaZ6zhBd64hU9cM1UDDYtOM4MdGPuJPYVmeZpUpxt
	 CxP3vSeq9ZCP6m39624Sc57rq5FepozIAKCkPMnbIPQtTvRKkebH/inQ2Rn70JUVWu+R1
	 IeoPCP2AcgDS+NPW9ovGgypAauxCJ177scfdvv8KwpXtyVul9K8RGFxP8qbE++EjbMW4g
	 rTWDC3aey7jvMIinB42Zxl4OAC9xLXbqkTEMwtPQ+6EuCxodiVSHoBy1rCNXfYehNsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4m0xoji;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382FE606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 09:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4m0xoji
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc36889656so3561755e9.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 01:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501063; x=1798105863; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtfTA9RfczTr0vf1VOjTnzmlsoDfbaaAoeYxnhgP6zo=;
        b=Y4m0xoji4VTkQORT0wrJDJcspogkdz6xu/cCiqi0qVaSQRPUHuHffoQuGELwe3KzDh
         OS6DlNISu6MEBPrc0wOMAtjcN/PvPSo3GHjXk7mJ11ghhJFPX0tjPtXp0vdlz8W675/G
         ZrKN6YcVqQh77Dx3smxGYQW9mTjrpuRye/R45A40tuBDJMQTn5ImBwUuQmrW3gfc2dEH
         gcI57opyzjc8izPtO4pJgWW8PwkLcwABkNjydmyy5R6fQ2QeiKQVUTI6TyKDLdAcjQgY
         vaMPzomyi3uN7AXn27HASMJAt1o4wQYG9Zl34iueMmWUbdodRHGsPs2TzEYk+cCESGAh
         vngQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501063; x=1798105863;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtfTA9RfczTr0vf1VOjTnzmlsoDfbaaAoeYxnhgP6zo=;
        b=VqQrxRlZiZBuihcyz90zxfrominCxsiV39FFxhwyozsqAtcVBOn7GXSjIwlXlkzWsH
         rgHTx/X9bh1+z7Y98dXmywAkgyjbzl63N/b5rtSBuLfD1LFdwZ7HNhrti4mYZe/hDOIh
         RbuYhO1D1aQeHbfgplq+bDiUslax3QZPmCzkxV3EzYzV3CPcglkda9AIjDtInJEQGBVd
         XqOJWk1E73Qt54mAez/yzw32uZlUn/Dcc+SZ3Jz3B16wrQbfOrG9XDaAnLNSPubPzxIT
         vyKoEfeXPFEc2Lo9FKANgOkstj39wPZBPB5Yd10lYwrKhl4OeCDR31fOUn6ypDntiC5x
         9eUQ==
X-Gm-Message-State: AB4q+uEXWVsS51iyUjFqoDfc7ft2P+pAUHjOINO87wg+ljMMLjkNQ22t
	sxWj3pAYXAPFPQOKHsGyalHIkPx2j5XJWWs3vzqWZ4xZ780d2hmCPqVmtQ7jyEJDOMs=
X-Gm-Gg: AZFdTZdWFztqfqoffmgXcsMsBknMbI5Y5YW/0fgsnNbOYGO9GOJyJZvrUy2/tsS9VJ2
	xe0MyFe/hnh/NKyaFbZUOpJV50LaKyovID4QGw9Tu1CUPW2xgwGb2pg9M/MspKZ7CGQ780wJNy4
	gl/ImlzTtgbgNA1pzH7rnUJQxelV3nbZjpi0++XpQLeldKMpwFk4HKcE9qTqn/JDpyi0tOyOhlL
	GEOa2S8wQi0aCt5+0m5W19rE5uYHWE96Mw90Oo4s05qS+cUVH6kjEIGxdaZicneyVjeWig0u7EY
	ClO7FTjsP/aQtps4AQNchCeu/fgSQLjdiwyAfWU+H5ffBhAp7ZSq09kXyrnclM5eZ06Xdg06R1R
	qlx6i3xn9LfnnamMkpcmUEq8KLFWFu/N36wpLI/tk9SU7fvhnJEREhuJfxxC9qF6Onhr074XBr0
	Qlq8suIiFNhwtcRS6ksy/Xt5FNTTNiJxDk7der1rKw/gJVCrN/RewRm4U8l8HgaD4qvg7qK3tDv
	bih4zZK+dsubMt1glcP9BjOGslEpWy3WY/szDpDRObpMyWbRGl+iZbR07NxHOcibpnWdt9ClaXv
	tFEv7LeyjWsouWxRPNDCv3yl75OYROeOtD1hG8Sy4DvtYVsm5wPEOl1cpjDqzZLN3Fr5LEX4aeu
	cGxQzEI4mVdb3gAsXLvjf/4lPiiJMtNzCwI9baoRWHdaxExtdyfhHGm4=
X-Received: by 2002:a05:600c:8b74:b0:4bc:366c:3a34 with SMTP id 5b1f17b1804b1-4bd9e0be438mr21499565e9.14.1797501063363;
        Thu, 17 Dec 2026 01:51:03 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:b770:388e:dc46:de13? ([2a02:8109:a307:d900:b770:388e:dc46:de13])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm236912585e9.15.2026.12.17.01.51.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:51:02 -0800 (PST)
Message-ID: <febfdfb0-f2be-4eb7-986c-a2d2ca448a4e@gmail.com>
Date: Thu, 17 Dec 2026 09:51:01 +0000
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
Subject: Re: [PATCH bpf-next v2 2/4] libbpf: Do not probe features that are
 older than BPF tokens
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
 <20261216-token_narrow-v2-2-fdee7a31c2ae@meta.com>
 <sashiko-outbox-273019@kernel.org>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <sashiko-outbox-273019@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 12:35 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] libbpf: FEAT_MEMCG_ACCOUNT omitted from pre_token and token
>   rlimit bypass
> --
> 
> commit 8abeda2e283c17e9a3d693fedc1efac408a07a7e
> Author: Mykyta Yatsenko <yatsenko@meta.com>
> 
> libbpf: Do not probe features that are older than BPF tokens
> 
> This commit marks pre-v6.9 program-loading feature probes with a new
> pre_token flag so libbpf skips probing them when a BPF token is used,
> and bypasses the global FEAT_PROG_NAME probe in bpf_map_create() and
> bpf_prog_load() when BPF_F_TOKEN_FD is set.
> 
>> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
>> index adb5d2e7fdfa2..658676dd75b0f 100644
>> --- a/tools/lib/bpf/features.c
>> +++ b/tools/lib/bpf/features.c
>> @@ -735,12 +735,18 @@ static struct kern_feature_cache feature_cache;
>>  static struct kern_feature_desc {
>>  	const char *desc;
>>  	feature_probe_fn probe;
>> +	/* Older than BPF tokens (v6.9): a kernel with a token has the feature */
>> +	bool pre_token;
>> +	/* With a token, a pre_token feature also needs a map of this type */
>> +	enum bpf_map_type map_type;
>>  } feature_probes[__FEAT_CNT] = {
> 
> [Severity: Low]
> Should FEAT_MEMCG_ACCOUNT also set .pre_token = true, and should
> bump_rlimit_memlock() be skipped when BPF_F_TOKEN_FD is set?

yes

> 
> probe_memcg_account() probes v5.11 memcg-based accounting by loading a
> BPF_PROG_TYPE_SOCKET_FILTER program, making FEAT_MEMCG_ACCOUNT the only
> pre-v6.9 program-loading probe omitted from .pre_token.
> 
> In addition, bpf_map_create(), bpf_prog_load(), and bpf_btf_load() still
> call bump_rlimit_memlock() unconditionally before checking BPF_F_TOKEN_FD,
> which queries feat_supported(NULL, FEAT_MEMCG_ACCOUNT) against the global
> tokenless cache.
> 
> In an unprivileged process with unprivileged_bpf_disabled set, the first
> token-based call fails that probe with -EPERM, caches FEAT_MISSING, sets
> memlock_bumped so later libbpf_set_memlock_rlim() calls return -EBUSY,
> and issues a spurious setrlimit(RLIMIT_MEMLOCK, RLIM_INFINITY) syscall.
> 

