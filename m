Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866198;
	b=2bshepkPLzomJyb9jX7/2dVaROnHGTQ9RI0jw7cCG2QzndbA/MfnZ20It1TULJkcpqvj
	 oYIYuI0SL+3F1a1kgJYb2YF6nVXQQwQZ7Mg5QHvQhdWIhv0mBJrzB0V1eHPmG7juQxwiJ
	 /L77juC/rsEp1YkRvjFY4t837lNhIfc+P6XI703eNir3XDxo4koIvOkrUK1ZGefTPtSYL
	 r/nfMpK2SO6D5dXSYT42pbd7eI3QdoLZynxj++mKqLi0QJ6l9RnV9EBidHST9HHqSmOKi
	 Iu1tJcfGLNzf40dy2wxGJfamZxIMXZCzDQbjP3uVbsEKJT1kXuqFIOtVmxeuOrT/tvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=6ayv4rP+QKNY/TbvmB1j46W9ETi5gZvUrkpvTjFIZks=;
	b=RCTWqxsDC3sqzHBPC771Ig0Y/wD11l6yGN3jO2qATqBhUFrnSRg7TzP1sts3xusGzKYV
	 tZECg4E0A3mn1VYWqGDQxrbO1qLAOfISXinChfkELqpZr7iXzKRecS2lrp5M5oof+fNu5
	 EWApwTNiK+ze86Ihi6qwyjjNAhHMekmL9iP8Y7Qs7URw01f5TpFDuccV9IJ1eC75Ko0ap
	 2W7++OtycaW6KSC+C1zX1aKK3KW1LUjP3bgBLimvGVEUjBAww0XCeVVj5AsXzK6yCiNzI
	 lv+xQo7tNJOAOEsAuYxtbe4g8H43z3T+QGfwFYPDBitrM2NB/90+zCQ+IhZu7RI2eyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MxrK3krF;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311F5606A33D
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 311F5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MxrK3krF
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so38292325e9.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866196; x=1798470996; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6ayv4rP+QKNY/TbvmB1j46W9ETi5gZvUrkpvTjFIZks=;
        b=MxrK3krFz0TRxF2p2egkX5YrKN5K71AyONNvHRpsCLOmycvxiJZ6UER4CN8uHqzw+C
         Rrt7rJLi75IRrp/5vRZAPobw9hGAv2J1EeAjjCqY7U3CrGwDiTaYuBnBte/d6F5wj8lb
         Emf+LIi2JEw2+25Pnwy2CXxm2ViVFBHZw6dWc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866196; x=1798470996;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ayv4rP+QKNY/TbvmB1j46W9ETi5gZvUrkpvTjFIZks=;
        b=B56fn/ugvgtjEOEV+2HPBeHBGlxI266B2E49rmQK+gQ1Bwk+2cHnNQrumNMuL1Q+yN
         B5QhLtpELjeziPPpUS6U/INhl2yZypCpk80Qw+q5M6Uc7QYyoo/G32CLQTCC0TpkXPAn
         qT4mu/9iy1AeeY9YXBgb6owDYr73CciSmj5ea/XHYsIPLdUfKNctqA4P4+5LCh5/hlSh
         GRmRxYmdC+04diA4iG3wwHlbiHGiYQjEuQ6G4VSchWeK43I28dYwkDXSiO9UwSNUwdb+
         S+JSLb/jk4IdbuFzRhxCdoZQXwkNrSQmtM5HI5qKlWGJe9B0ew3dK3ikqpZkIVzgNt2z
         /BFg==
X-Forwarded-Encrypted: i=1; AL+hErGZGQR5pfXc9/aEDHUsjqRYCJvu63erdY2D7JWZCZFKJBnif3zzn4wolrdVb2Q0KABtz61erwhNy+GGcfcGK7U=@lists.linux.dev
X-Gm-Message-State: AB4q+uGNCW3zTu3OVQonbdLR6XjTXJY67rX1BbFoaaJbI5NgqG7HlD3w
	1hKkySjyn+77bSeJTAEm/X0W/dQEFF7fki2qFgJPo3tob8Jm7+6NbvEu2uSsGMJdlKU=
X-Gm-Gg: AZFdTZe1QbIV9S5sueq6WAePhEFtlSg8ZYOrGm/LycYw+QJIY6V6zk0P0hrL00AJ6iC
	jEGXibA1uZO4t7OLtamEwtn1NylxLDKdajMbrZQL/cqUNpKhp1nJKKxeCcP477602gbZ5RcmA2+
	6vb1o7noKnC9TB1OS+pHfynYVgP+PAUeMm+n0K62c/TIJE0YEgfbNh46x6WMFs/bxd5gLX3GAFO
	OT7I0KtG7hW5oahvOvAad4mzp/jOBuDyVPPvrqWsoJ12hdLQuvn4iwfoQCacp1QQya6/RS7E9FV
	oLPoD93husHr0yREjuKp21nUbbCmmyspNl0SlrguT8FM2AjvmCA4xHHUxhilnDpsAmTnEovVg3N
	Am7Qkh+yAKQFNrUfrI7IQt7XL1ifzpVcksuLbkrF0+7MByhincUNdxW5sml1R85S64BcagY1WzV
	IUHFUIzzQnhzDwHsMFI60WsdXRjULmapOVs1krJ630VM+g5i41QSKo2SCVhJkLxQE0DLU5CEAOc
	r8UcuZPlIinazYftsBkDTrpOZUhg9ZlMsL8JUEpNnPlSBBhjyWHO7c3Mh6HwNQf4f2L0ARJ1GFV
	VB2fCE6H+cg04mptZd6icE9vh/OWy+1/dk9BYDMVO1WXZHF7YIgIoTyUejI5aMQl7AQnI6Ui7nf
	dKCFeLeXt+MiKB5Dek+0rrevCNDjMUEFK8LdWD6axlk/xZWP11FfXV7BFsnj8KoZJJfaTaqu7it
	Q8tL5VRQnmJLK5OyFtK6AlzmNQLXwQ3iruZUNjHlhdvZEqG86kwyukakns+PaR5YFq9cClP8EDq
	+Gkk/nk+g==
X-Received: by 2002:a05:600c:37c9:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdb2568c02mr112274785e9.25.1797866196565;
        Mon, 21 Dec 2026 07:16:36 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm229514965e9.0.2026.12.21.07.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:36 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:33 +0000
From: Chris Down <chris@chrisdown.name>
To: David Laight <david.laight.linux@gmail.com>
Cc: Petr Mladek <pmladek@suse.com>, sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Message-ID: <aylC0c48vlCV8iHe@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org>
 <axtvvtUrDj1iA3eX@chrisdown.name>
 <ayKNH7ysjjCKWmzb@pathway.suse.cz>
 <20261216163448.523dacd7@pumpkin>
 <ayP0iyF0WFnGkmYj@pathway.suse.cz>
 <20261217223210.35aeaa5e@pumpkin>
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
In-Reply-To: <20261217223210.35aeaa5e@pumpkin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

David Laight writes:
>Having a wrapper function that actually validates the numbers and,
>at least initially, only generates a messages if anything other than
>the first value is changed might be more sensible.

Hmm, I'd rather not start validating kernel.printk now, since a script
which writes values out of range today would start to fail (people do write
things like "0 0 0 0" to it).
