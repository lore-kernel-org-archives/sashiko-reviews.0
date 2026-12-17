Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519066;
	b=rqK/NIwn15q+PVmMH7NdmzZW0+KmyPemyl9MsfCFh1QCCRH+3+XZu8gyt0a6zhV+qlnY
	 oEb/qHH8y10MpKwHTQJ6gTxBS5F1iMLMd4ppwqog2KSVyLSQsYL+2EN9U34Zu+loVo6l/
	 w6o8DZywdpKjcDIuInyF7PFXG9xpp8jgDsbjZBfgJ7wYS1DxL9caTLJcYl3hB2EB7vkn4
	 ycAsOroPEQBk8lxkQuC+NnQ1NSJjiCLA7gckBP7QDpG+sZ+9BZ3JjxQZENDkAUVRUxVag
	 /9K+Qd0E11TXaK96SMqtRjVjtKlcv/v5rqwmlZcgC2I9MsFCDEbOvnbGVwcwE1T48MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bGcdODjfT8bFxtkOLD/bqxhRzQcMv4Kr36+fR6rp3oA=;
	b=uG53Zvc5jZUpELuV7hm7FmL9O46NHayBaYu6u/AORFxg/fTJKglZOnfb6HE7oNKor2Uh
	 f6nlFsI2BFuv57blt/uKKznr6eDgpl3hddqCole7R9Oc00CTiAhNEq0t9zD+p8qc/UjjC
	 tJpigR83JaCmRpoIumhrPdHUb1wMFL3LujRLcWNrsWXsS8ia/d2RraqIf4wr2d8OTE+AI
	 aY4Ux8RgVhHofg+g7+l3dErHr80I1NbZGvauWCwZvTmvGXlQMgjTCTbAe+E1hjUJLzbKe
	 83E34M+Dqt3dWmAkRIA6M+Xb0f0PIf0Sl7L2YihbbsTXhdKwkkC0gdo41iQM7XZnFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=hjhYEr7P;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2DF606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 14:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A2DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=hjhYEr7P
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc28257948so6943335e9.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 06:51:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797519064; x=1798123864; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bGcdODjfT8bFxtkOLD/bqxhRzQcMv4Kr36+fR6rp3oA=;
        b=hjhYEr7PWWAI8/e59aao8z/2Sms5r/8pIT57/DvzEFIPFOv0Hg8Bk8hnrhR3omemEV
         iS1ZlJatt9NtmCvMQSFssiB0+UkHiAN+44F8bng/VlYN9dua50AjVtplGHvY+1H+vrS8
         VKbwO8KCon6rx7tX0tWpDJzeM3Ffbs+/5bNE520lcnNYxlPlO1cXBnUZuhD/VpWKp7JO
         /0wr+fU4WMYm45DJzLBhUSQzcA3qKp1y8g+W98zhUm4QJEhGhm3Yd86MVP+PRUfsyBPk
         ctYMpWkhScqbCL23wuQ5G7K8Xy9Y1233GxX+m0ZDTTMamLgCG0/cyS2vxosfV5JGwOjn
         V8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519064; x=1798123864;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bGcdODjfT8bFxtkOLD/bqxhRzQcMv4Kr36+fR6rp3oA=;
        b=dwNZ8gyHGVfOmE25Cki++F7z0U0xdu4Ury4JWK9I2eJMDMkzLf49zlRYVh9uaJBSxu
         sx8SfCr6pbEFPbyeFd9TRW577hvaTCUTOaRY6ZxxJDYLatYAf3yuWVGhXZbg8Wc6GmTT
         SMzsDgZQLgU5z9JGK95rnbdfq3IOpHAPqdo0UGA54OWs6QRY7dN6doDnwx0LCNwWTum6
         Z99/Pq2zQhkC74caFSL0lEeXpkBbXqxmqpI5DMANZHcOAdolcaMBS7GUZrRj1vm2HwrG
         wXhCNZLPvnPgzfQLnJanjybnV9JD0ct1PT60WWYLn9F3V/MyA+hrT1AJaY6KoZzdNo+B
         TEWw==
X-Gm-Message-State: AB4q+uHpFQMKVx774GFPGXW17Cl2qD+emXm/MRsJjFQ3j1mM8t57TTKc
	n8EZMHiemCMwB9wUjq76dF0bVItEPaUM8KOxKwzDS/CGHXOaOU17shnnhjAGndmAxP6ddr72SvK
	HK2VU
X-Gm-Gg: AZFdTZdEwThIAwpwBXya6mt9Ua0IXoLChmeKsoz4J/AHndxebuz2FLHK4PE5W/uAHOx
	mnVAx9feEEjWD6EKJvjKSKZL3wbVxncSUUkCQLx4OeIOXCsr3lF9WtQxdoHckaVuPICqS7fgIzx
	VqXLrZzhOLLnkewjRRGeKnplq3EGQZQVACBa/f0SYqV/BCMQQJbFSGILU5fJ6Vtb2hSV5Fio4Ov
	v6VHemLzwEdEU0ytOhRF4RXk0kKVcC1mD6ZECVxgiW0Ol8u9dhnLjwmL2FH/RSMbbnBq9EYULYC
	oe4h0m4lQznFbdh7DcUWPbq9D2GYKYFJXApXPgeVJWg8Y1pByk8L43T65wfAV9KEfT+qI1nllRt
	BuT8m+v1mZFlF3kBEmum5QpA48+ibgHNAO49lttVT91pKFqGWdZX0UKnVJ+AmMTEmlelh+HWrRJ
	mWoBOQAiC8drhpBZSR/78s6G5zSAw3Jx3pg+zIUCef317nSLavtFspCP+oNVwN6OBDxD+m2/duD
	cBNyMXb6fzTtNKCNtGuD8CNmvSwBf6SMQG9IdAZhmPDZVGU4ZgzDHuibfQSBYBbxPRlgjbnzh87
	jU58AGQDKeyY1RQXAkrmZeeC24dK1e8e6LifqdG9W3H4M4bgCI0d4bvGnsmL4eASQpqYp5t1vcI
	vrAtNuXVUhz6r3gT6lo/f+2WG9w==
X-Received: by 2002:a05:600c:3e86:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bd9deeb2aemr35529205e9.0.1797519064142;
        Thu, 17 Dec 2026 06:51:04 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd95e5dfbesm106550655e9.8.2026.12.17.06.51.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:51:03 -0800 (PST)
Message-ID: <f077c1fa-82ee-47bd-b5d4-e6f4d2a8a200@blackwall.org>
Date: Thu, 17 Dec 2026 16:51:03 +0200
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
Subject: Re: [PATCH bpf-next v3 05/12] net: support XDP multi links
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <20261217134102.1002987-6-razor@blackwall.org>
 <sashiko-outbox-275481@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-275481@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 16:23, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] net: bpf_xdp_link_update() rejects compatible
>    expected_attach_type updates
> - [Medium] bpf: BPF_XDP_INGRESS bypasses BPF token delegate_attachs
>    check
> - [Medium] net: shared xdp_mprog_anchor dispatcher starvation and
>    premature eviction
> --

None of the these need changes. delegate_attachs only filters
expected_attach_type at load time (bpf_prog_load) and BPF_LINK_CREATE
never checks the token for any attach type. tcx and netkit accept any
SCHED_CLS program the same way and a program loadable as BPF_XDP can
already take over the device through a BPF_XDP link. The
expected_attach_type check in bpf_xdp_link_update predates the series
(382778edc826) and applies to BPF_XDP links too and SEC("xdp")
programs are loaded with BPF_XDP, so in practice old and new programs
match. The dispatcher miscount is the existing accounting of bpf_dispatcher_add_prog
and bpf_dispatcher_remove_prog when the table is full which a legacy program
shared across devices already hits. It only causes a fallback to indirect
calls once more than 48 distinct xdp programs are loaded and it is better
fixed in the dispatcher itself.
