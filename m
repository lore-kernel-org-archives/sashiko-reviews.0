Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922779;
	b=Hf7supx2HfJxvKE9bo/VJlZMqqMNhmyt/P4cM0hrB/mH08WPIx4GmR+13RRZzfjbzz0Q
	 bClce7O9gNQ8nh3EU+CBgjHba6OlnDid6wUVWpqwfQ2P1kq/5DXXHGpj1dMGCJ7b5ZZQh
	 teEU87DoiZi8MU88S+YEa+fV9/Azte27kQcjeKvHKon9qtHZzdgfx7W8xSuor0SoqR0sC
	 T2Y807Yx9UqkizwenvFg+3m1M/20tnnFQxQGqy0A1zOAChFNp2MZ+cqrwXxbCj/osOIFu
	 35o1gpgAZJ6IPjBd/ermvmy3/3UFqLNvYQhU3SQ0L+Cy1hXSvLVdnZjWgnmOOiLFXdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=g1oPZoRZ6s+mS88syjLxqpPoND16IBPRABoGXYxjDpE=;
	b=5V+Kso+Db7ebU+/IbgGmEmq3fl5HqeaodI4GtEO8kC605BvZ1jG6Qa++VaHZ/+fB5PQ0
	 VIKBynB+sGLxEVzwTMh9q4nha1wXMbn/xrSfFmyzQ9l1cusmSncnDx9s2Uzb7v/eQ0mIF
	 XFtm2OnwuzizpqHE1XgNZs4Rr46kEps6Su0qOsiRswmPUddleWsnF9QP4vyOK6pLKlRo+
	 MQHYLKgsA87NjDZvlpd9Q8GAMMYD3C2FyKk3SudXLwmViXNSB0hwLWibRRfCGNwqOrtTl
	 dmIIUM0ucQKy/N/5YJBTx02W2XrTXxKweoF3qJxRKqpW37TVebcLn+slM+6TK2Ka2Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AxO8LkxC;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6AF606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 17:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A6AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AxO8LkxC
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1616967f8f.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 09:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922777; x=1797527577; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g1oPZoRZ6s+mS88syjLxqpPoND16IBPRABoGXYxjDpE=;
        b=AxO8LkxC9Gpnfu56TcenqpnQUCc+UixKhj8oSGnNVvvfLLrH9aRoMylBND5psXsh0y
         kWI26jbZdQHLboX1jxZZKyA3jr5TrolSlSfFgnWrafzsIp12C/8N50IrC6PpqyPi3iva
         F1cTqjn2Q3HJeNebbsTj7JjNTjey3AHjnc+vAuTr4fh3AhwTLrss3eCQvnp5deSh17uH
         +4qk90VxwZjGDemKvpAC4GgCD698VB1GADKJNKi47Pf49fszRWGltcO5gZEtv5XAPcnV
         iH+l8afyQIWEKT5d1KR4uwCpymCiAIJjbMJ0KoWoBY5gb5ogogZHv6rPdqjMhHh1CsRe
         NgkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922777; x=1797527577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g1oPZoRZ6s+mS88syjLxqpPoND16IBPRABoGXYxjDpE=;
        b=Q67iYj9Tbb1XzRvw75LC6Q09kyWAw1oD0vjvJkmLy6lYtcbx3wC9O50TmjOY0R8PKc
         JE4GjJIK8shX6O5wCQBWKjaDcdOXoTKcNTdZ6FIV1mHXaXiXiU5eAKPA21NasorH2BOU
         CDNaYwyU0pcPeprMAsC0FeihjYhi61C8s8thZ9g7+/JwiNgjLknAcwoFZUfJymwrrT+W
         DN+JNFe25Cd3ugQmjz7pBEy020xoPqvTmh0qlKuPH0n4ibxkTTzFV9DcbWwLh3/+xgUL
         Z94mzFOtg8x69GdHeEMfz60dVwcKEH3zj62h5WeVjBQHCQSfti+4ePrr9SAYZ5x8+Y1f
         ysfQ==
X-Gm-Message-State: AB4q+uErNgtaiI7TNms5TvfZMpDJ/R7gch0oB3cfWBXsTSahS2URZC0i
	gWr1TRU5WhtEDFpyi6MLoUmPH+ZEhZZHuvnN329raF6Z/M2JLusuoLdu569a6xjmI6Utx/9PgTx
	M7elgSjc=
X-Gm-Gg: AZFdTZdTUevZzbNJKYA0R328x5sywjLEj3pdS2bzDdAsx7Wf8BTqNdAAuXC/qQFsBa4
	TPR6RISNYeSKi/d6zHF7Ul85spKgDetSIObI6EiYNBi+GcacOSzllIg8w25huIPSYu4cwAAbOK0
	bvw8p950GUsgIzfxen7fjZcmMjIGCIJrRHphRFOtv3WqHoIQNwx9mvAx0gONsW/FX0nKHzh0h24
	imLrB811tmHeHe6juddi5Uk5ycKLmAVSaOQhXa+I4MKILg82s4sz+baR5giypYAnSKZ16EpMHtR
	megr2QnCC5V2RguwG8jc5mwCK8tM5wC5FmdhfV8w+R15kl6hWuuzp7k7IiNrJ7XlEpxscQJIig4
	MapgNk8BQl/EH2YmZ6cux5YMfIEf7w2rVgTLDLbzQjk/eNdG24lvxCCX9GKDExmSHdFY3apoDtL
	hhsvb0eSyzobpa/1EcVNPwkGzkeX+9YvYXVPkhSUfiRZWoCbX3cdSzaAMXYqg8m+8E5dfoJBtny
	qnVHnIVVSwG9T6aRQTHGHlKknHmYtI4s47df5CUgGrKgGZIS2IfHyQTGp+o18HCUTTdt74PMIxb
	akf+Uu7nzwAQvxTQoiiH
X-Received: by 2002:a05:6000:290a:b0:4aa:8da8:4bbc with SMTP id ffacd0b85a97d-4e04c9b4a28mr12652767f8f.36.1796922776782;
        Thu, 10 Dec 2026 09:12:56 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e1c18ddc47sm7243108f8f.11.2026.12.10.09.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:55 -0800 (PST)
Date: Thu, 10 Dec 2026 18:12:53 +0100
From: Petr Mladek <pmladek@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: Chris Down <chris@chrisdown.name>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 01/18] printk: console: Add a sysfs class device for
 each console
Message-ID: <axrdlRWteFEe_aDw@pathway>
References: <cover.1796617059.git.chris@chrisdown.name>
 <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253291@kernel.org>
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
In-Reply-To: <sashiko-outbox-253291@kernel.org>

On Mon 2026-12-07 04:48:12, sashiko-bot@kernel.org wrote:
> This commit adds a "console" sysfs class and registers a class device at
> /sys/class/console/<name><index>/ for each registered console, creating
> devices for early consoles during printk_late_init().
> 
> Link: https://lore.kernel.org/r/87fqxskdpl.fsf@jogness.linutronix.de
> > --- a/include/linux/console.h
> > +++ b/include/linux/console.h
> > @@ -16,6 +16,7 @@
> >  
> >  #include <linux/atomic.h>
> >  #include <linux/bits.h>
> > +#include <linux/device.h>
> >  #include <linux/irq_work.h>
> >  #include <linux/rculist.h>
> >  #include <linux/rcuwait.h>
> 
> [Severity: Low]
> Can this use a forward declaration of struct device instead of pulling
> linux/device.h into every user of linux/console.h?
> 
> struct console only adds a struct device *classdev pointer, and
> console.h already forward-declares other pointer-only types.

I do not have strong opinion about it but it looks like a good idea.
There are people working on reducing includes to speed the build.

> Moving the
> device_unregister() teardown in unregister_console_locked() into a
> console_unregister_device() helper in kernel/printk/sysfs.c (with a
> !CONFIG_PRINTK stub in internal.h) would also avoid compiling that
> unreachable teardown path into printk.c when CONFIG_PRINTK is disabled.

This would make sense as well. It would make it symmetric with
console_register_device(). But I could like without it.

> [ ... ]
> 
> > diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> > index 5dbcf8a9909bb..284c1824db228 100644
> > --- a/kernel/printk/printk.c
> > +++ b/kernel/printk/printk.c
> > @@ -4209,6 +4209,7 @@ void register_console(struct console *newcon)
> >  	if (use_device_lock)
> >  		newcon->device_unlock(newcon, flags);
> >  
> > +	console_register_device(newcon);
> >  	console_sysfs_notify();
> >  
> >  	/*
> 
> [Severity: Medium]
> Can calling console_register_device(newcon) before the bootconsole
> unregistration loop leave a real console without a sysfs class device?
> 
> When a real console's probe is deferred past printk_late_init(), a
> non-__init bootconsole such as early_con for liteuart stays registered
> and receives /sys/class/console/liteuart0 in console_setup_class().
> 
> When the real liteuart_console then registers, console_register_device()
> calls device_add() before unregister_console_locked() removes the
> bootconsole.  device_add() fails with -EEXIST and clears
> newcon->classdev right before the bootconsole's class device is deleted.

Good question. I believe that it should not be a real problem because
the boot consoles usually have another name. For example, the uartlite
console:

    + early console is called "uartlite"
    + normal console is called "ttyUL"

If I get it correctly.

> Calling console_register_device(newcon) after the bootconsole
> unregistration loop under console_list_lock() would avoid this collision.

I am not sure if this would help. Some parts of the sysfs removal
are asynchronous. But I might be too pessimistic.

Well, we might solve this when anyone sees the problem in reality.
It should not be a critical failure.


> [ ... ]
> 
> > diff --git a/kernel/printk/sysfs.c b/kernel/printk/sysfs.c
> > new file mode 100644
> > index 0000000000000..f593b9eee830f
> > --- /dev/null
> > +++ b/kernel/printk/sysfs.c
> 
> [ ... ]
> 
> > +void console_register_device(struct console *con)
> > +{
> > +	/*
> > +	 * We might be called from register_console() before the class is
> > +	 * registered. If that happens, we'll take care of it in
> > +	 * printk_late_init.
> > +	 */
> > +	if (!console_class_registered)
> > +		return;
> 
> [Severity: Low]
> Should console_register_device() assert
> lockdep_assert_console_list_lock_held() and document the
> console_list_lock() requirement in its kernel-doc?
>
> Other console_list_lock()-protected helpers in printk.c and nbcon.c
> assert the lock, and this function relies on it to serialize
> console_class_registered and con->classdev updates.

I agree. It would be great to add the assert.

> [ ... ]
> 
> > +	if (dev_set_name(con->classdev, "%s%d", con->name, con->index)) {
> > +		put_device(con->classdev);
> > +		con->classdev = NULL;
> > +		return;
> > +	}
> > +
> > +	/*
> > +	 * This class device exists solely to expose attributes and does not
> > +	 * control physical power states. Power is managed by the
> > +	 * underlying hardware device. Disable PM entirely to prevent the
> > +	 * creation of confusing and unused power sysfs attributes.
> > +	 */
> > +	device_set_pm_not_required(con->classdev);
> > +
> > +	if (device_add(con->classdev)) {
> > +		put_device(con->classdev);
> > +		con->classdev = NULL;
> > +	}
> 
> [Severity: Medium]
> What happens here when two distinct registered consoles share the same
> name and index?

We should avoid this situation in general because it
would cause confusion.

It should mostly be fine because "name" and "index"
is used to match consoles preferred via the command line,
see try_enable_preferred_console(). So we would have other
problems.

> register_console() only checks for duplicate struct console pointers.
> drm_log_register_console() allocates one struct console per DRM device
> with name "drm_log" and index -1 (resolved to 0), so multi-GPU systems
> register multiple drm_log0 consoles.

We should rather update the drm_log driver to use different names.

There is a similar problem with netconsole. It started to allocate
struct console per-target recently as well. And there already
is a pending patchset to fix it, see
https://lore.kernel.org/r/cover.1796594604.git.chris@chrisdown.name

> On the second console, device_add() -> sysfs_create_dir_ns() hits
> sysfs_warn_dup() and returns -EEXIST, leaving classdev = NULL.  If the
> first console later unregisters, /sys/class/console/drm_log0 disappears
> while the second console remains active.

We should warn about it. It will help to prevent introducing conflicting
names in the future.

> [ ... ]
> 
> > +	console_list_lock();
> > +	console_class_registered = true;
> > +	cookie = console_srcu_read_lock();
> > +	for_each_console_srcu(con)
> > +		console_register_device(con);
> > +	console_srcu_read_unlock(cookie);
> > +	console_list_unlock();
> 
> [Severity: Low]
> Is console_srcu_read_lock() needed here when console_list_lock() is
> already held?
> 
> console_list cannot change under console_list_lock(), and
> for_each_console(con) is used for the other console_list_lock()-protected
> walks.  Using for_each_console(con) drops cookie and avoids holding an
> SRCU read-side critical section across sleeping device_add() calls.

I agree. We could use "for_each_console(con)" under console_list_lock().

Best Regards,
Petr
