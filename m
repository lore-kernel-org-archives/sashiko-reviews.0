Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255466;
	b=efYURSEfiDKPi2PVXq8LJMYhY/5Z+IpVXBN/en9rRcyknZQKgVESKnTGgJ2rhGFtVB6j
	 g/p350vu1E3eBUXIRpdg4HfaJ5Yez5S6ALJVvhYnxCJSZVB+Rvh5VRGGkAU0hznRgsOTr
	 6QyixOgP1ENf+sdyC5Tsa6FGPPlGJekzZ068mPH1LhhW3I4LLXHTn/xTz9hq6c78cmzm/
	 ue0X6N4to9mvFDala7QYyq7DXjfu1qb7ra3hE4uD1gKiS6z1KFuwGb1WYzQOX8z4zseuv
	 vZCp+PGgJpyl63NruoAA0RXMVTUd8wIkvXNCXxd2i2z9Y8KbUpiW6EYj0MbvYHJZpUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RQWuwQLiMs3u/Q7tUmue5iAVCFrogcZdTxbOP+r8zj8=;
	b=jkX/vfxlOEwDRpNt9BP6pUY9XUNgDdGQ1DuS6frA+M4bu9yUlw7toZGsJ6EXnPh+taBC
	 NsTwExIc/GAMjLxZ+2/Pe2PHFiaA8HAp/6n1qlilh5iq4TYiqWezNxah/jUeaB1B+I4zb
	 yJkbqFgg3YSs47I2NDtpcsKB2RKHMjFBgHP2h4/KP/K8sZZOXhE+pmaJLQXRHlymZa/Pe
	 f2cQdfnylUeYAnQzab1258ck3sq3AFboaiEeXGpwKhf1xm5Mob4+OvWl1l15N7W/lkop7
	 /Pic/9m3+a+luIakY8pwr/D7xFkHjh8D8CPKY7wlstJICWTqsWFaaOCMuQLEgK9Kcjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SNho1D0I;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04B3606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 13:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SNho1D0I
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1720028f8f.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 05:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797255464; x=1797860264; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RQWuwQLiMs3u/Q7tUmue5iAVCFrogcZdTxbOP+r8zj8=;
        b=SNho1D0Iv0I2YlajCIc6mfNeOh2F6Swoo2tknQ5pJA5r2Asg42BXH469O/VrmSarQR
         AWNBOLQ4T/yJ9bk5H14vBZJc+vFfBnR82evxS+vm35MnnWcp80Hy8PGEd568D7QmHION
         KhfMghygSoqzTJ/c8vxE26a4R8LPuomCorf5wgcVA+PveJ2HPpfAQaz3L02+zhZ1M+vM
         SOrtO0lpN5nk//d1TibscBcU7tyB8z/UmbLzv8ueKz9Z1rQLQ6EnpabKX71qSTlsG5/I
         QqlLJbWfdcV2pykyJwJLxKSud8I+TzEaTyTGwONxkNvIoLLQttKesU3Z4jDac+UVMVxF
         67Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255464; x=1797860264;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQWuwQLiMs3u/Q7tUmue5iAVCFrogcZdTxbOP+r8zj8=;
        b=DFWsw1Jcma1MVUUBpLiLSfE6vLQHgaMQmctBjrU32DJfcOq4rnlUkbiZZnc4yfz+k3
         WNU5Ooxl3RhmCVh+TwindIjmBW+TudU/QExDvgGJ6kIA3MlgEZZeEQXlfnjF6dgFvsAl
         of0pfVnMZJtvCa36lgc2k9l3uM0w/Z4mV/Fayfg/jjnkLyWIFH4r3qD7JWQX/nqM85ge
         zcZLFokzjSzu8IEG676UQH1P2qfFOhXXv++kHLXfPL5wL3DD1dgksw3NM0fNR70T9W7L
         534I/niqVv9QRg/oBg5lJzimlpN5mQ/a6vshqQGvglcQiJ6CUW11BlnDy1+6e1ILrt0C
         cl6g==
X-Gm-Message-State: AB4q+uH/a78HfRxLSv5ic9x0bd656aAq0ZErthE3Wg/xdT1w+z6T0ncy
	4IgUuSZVDdhzeQ1pdrDnJo34pKH3wQsp34LT3EG1oIVplDIX7bocHcQyp2k+4RccQnk=
X-Gm-Gg: AZFdTZeIAdNTpnhIqmIAqlngqGbeUemhrXnwzsce2RNK0DddD4kcEfTaUx6LD3T+tR0
	Ixw925MAoRPYTFMLS/TynLCTQ7A4NDvghAhq04dhsbniZXCRGaZzyUb2rvKOUAYmZ50OPmt/V3G
	kLdvX+ryrjKJfy1Iv5xyxBTAFzjlkl/ECL/9Ueuz5bNpzvjPj7z93oNvkX4dQAW+Xcv/wyDf8ep
	su/+uLMM2CCHyHBA3Pnajo5F1zXAY4ac19o3oIOs7Dqa/CO/+uZVCslmi3mSIfcXnXWNlLbCFbs
	ZFSZnuIaivxqdsgZ9pZKWg9QXbjD9LCHyjd2wdF8QXA2mcabRrMqJTmLMbM1MOtfLUrgM6XLnS8
	03sN9CQ0KguxH7b2YJwJ4ntwAoS5WCyP/AMgcHvbRv1w+imiODMgrlhLrPvih3/oDX9/Z7knY6O
	IT+VBmKzS6E0+UE1oLBWcmQ5Wjmq6QCjuwFsOFTkbcAlXc4/tnZSznbh0z+SZN+865wsSLxfDKt
	rb6dCA1RInOgBTIgunywOaQsxG3z24siIWs3ifQuqM0RPiEvigqpm+rqB2bpSBytoobNpicbvNf
	SfLi5l1GBZT5kIw/Pd4rocNmbe12A2ov1iyMuxr7sd8f
X-Received: by 2002:a5d:5885:0:b0:48e:3767:d885 with SMTP id ffacd0b85a97d-4e4e884b32amr10791003f8f.53.1797255463920;
        Mon, 14 Dec 2026 05:37:43 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d643d9dsm9811464f8f.55.2026.12.14.05.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:37:43 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:42 +0100
From: Michal Hocko <mhocko@suse.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <ax_xJnHLUyv84FSp@tiehlicka>
References: <20261202212147.379270-1-mhocko@kernel.org>
 <20261204090827.568530-1-mhocko@kernel.org>
 <sashiko-outbox-251335@kernel.org>
 <axbF1lkAO8Fo8bq-@tiehlicka>
 <4dcd0d1a-808b-4822-8fab-411fcbae8d67@paulmck-laptop>
 <axqbXhKs7_IlQuqb@tiehlicka>
 <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>

On Thu 10-12-26 09:34:46, Paul E. McKenney wrote:
[...]
> > > Also, please look carefully at the rcu_barrier_throttled() function.
> > > Is its brand of throttling really what you want in this case?  What
> > > it does is:
> > > 
> > > o	Loop until it has been 1/16th of a second since the last start
> > > 	of a throttled rcu_barrier() and this task successfully updated
> > > 	the start-of-throttled-rcu_barrier() time.
> > > 
> > > o	Each pass through the loop waits 1/16th of a second, then checks
> > > 	to see if some other call to rcu_barrier_throttled() invoked and
> > > 	completed rcu_barrier() in the meantime.  If this check passes,
> > > 	the rcu_barrier_throttled() does an early exit.
> > > 
> > > o	Upon exit from the loop, rcu_barrier_throttled() invokes
> > > 	rcu_barrier() and returns.
> > 
> > OK, thanks for the clarification. It seems to be overdoing for what I
> > really need here. Especially for the group kill I would be more than
> > fine to wait for the first batch of rcu callbacks. This should free up
> > just enough to not worry about delayed frees anymore. The problem is
> > that I have not enough information to make that decision at that time.
> > 
> > So is plain rcu_barrier acceptable considering that in a group kill
> > situation it might hit many tasks at the same time?
> 
> It should be fine.
> 
> And if we do hit scalability problems, we can apply the same techniques
> that we currently use for synchronize_rcu() scalability.

Thanks a lot Paul, I will use rcu_barrier then.
-- 
Michal Hocko
SUSE Labs
